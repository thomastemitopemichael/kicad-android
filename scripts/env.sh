# Source this file: `source scripts/env.sh`
# Central definition of every toolchain path used by the Android port.

export KA_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/.." && pwd)"
export KA_TOOLCHAIN="$KA_ROOT/toolchain"

# Build machine: macOS (the original setup) or Linux (GitHub Actions)
if [ "$(uname -s)" = Linux ]; then
    export KA_NDK_HOST=linux-x86_64
    KA_QT_HOST_DIR=gcc_64
    KA_DEFAULT_SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
    KA_DEFAULT_JAVA="${JAVA_HOME:-}"
else
    export KA_NDK_HOST=darwin-x86_64
    KA_QT_HOST_DIR=macos
    KA_DEFAULT_SDK="$HOME/Library/Android/sdk"
    KA_DEFAULT_JAVA="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
fi

export JAVA_HOME="${KA_JAVA_HOME:-$KA_DEFAULT_JAVA}"
export ANDROID_HOME="$KA_DEFAULT_SDK"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export ANDROID_NDK_VERSION="29.0.14206865"
export ANDROID_NDK_HOME="$ANDROID_HOME/ndk/$ANDROID_NDK_VERSION"
export ANDROID_NDK_ROOT="$ANDROID_NDK_HOME"

# Minimum supported Android API level (Android 10). Vulkan 1.1 is mandatory on
# 64-bit devices shipping with this level or newer.
export KA_ANDROID_API=29
export KA_ANDROID_ABI=arm64-v8a

# Application identity.  Published builds are unofficial and must not use the KiCad project's
# own namespace; development builds on the test devices still use org.kicad.kicad.
export KA_APP_ID="${KA_APP_ID:-org.kicad.kicad}"
export KA_APP_LABEL="${KA_APP_LABEL:-KiCad}"

# NDK linkers for the Rust platform crate (platform/), instead of absolute paths in .cargo/config
export CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER="$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/$KA_NDK_HOST/bin/aarch64-linux-android${KA_ANDROID_API}-clang"
export CARGO_TARGET_AARCH64_LINUX_ANDROID_AR="$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/$KA_NDK_HOST/bin/llvm-ar"
export CARGO_TARGET_X86_64_LINUX_ANDROID_LINKER="$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/$KA_NDK_HOST/bin/x86_64-linux-android${KA_ANDROID_API}-clang"
export CARGO_TARGET_X86_64_LINUX_ANDROID_AR="$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/$KA_NDK_HOST/bin/llvm-ar"

export QT_VERSION="6.12.0"
export QT_HOST_PATH="$KA_TOOLCHAIN/qt/$QT_VERSION/$KA_QT_HOST_DIR"
export QT_ANDROID_PATH="$KA_TOOLCHAIN/qt/$QT_VERSION/android_arm64_v8a"

export VCPKG_ROOT="$KA_TOOLCHAIN/vcpkg"
export VCPKG_DISABLE_METRICS=1

export PATH="$KA_TOOLCHAIN/gh-dl/gh_2.62.0_macOS_arm64/bin:$KA_TOOLCHAIN/autotools/bin:$KA_TOOLCHAIN/venv/bin:$HOME/.cargo/bin:$ANDROID_HOME/platform-tools:$VCPKG_ROOT:$PATH"

# vcpkg autotools-based ports need a host pkg-config (built by scripts/install-autotools.sh)
export PKG_CONFIG="$KA_TOOLCHAIN/autotools/bin/pkgconf"
