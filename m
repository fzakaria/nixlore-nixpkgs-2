From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vulkan: 1.2.198.0 -> 1.3.211.0
Date: Tue, 03 May 2022 06:13:52 +0000
Message-ID: <170366.c1115770983@nixpkgs.nixlore.dev>
In-Reply-To: <170366@nixpkgs.nixlore.dev>
References: <170366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170366#issuecomment-1115770983
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, also seeing this for cross-compilation just now:

Build log
```
unpacking sources
unpacking source archive /nix/store/qk7x5x78j2p943d4fs2l5l34hdyiwgk2-source
source root is source
patching sources
applying patch /nix/store/wyjhd12vda66y64x6m3q3i056k8z66vp-fix-pkgconfig.patch
patching file loader/vulkan.pc.in
updateAutotoolsGnuConfigScriptsPhase
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/share/doc/Vulkan-Loader -DCMAKE_INSTALL_INFODIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/q246rpxhmjg530bqs5nyclpyg1kl32qf-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/q246rpxhmjg530bqs5nyclpyg1kl32qf-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/aywldli8wshw2wfx0ryx14rq8ljlvfwk-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-strip -DCMAKE_RANLIB=/nix/store/rnhh2n9bmabrjm61sa2w4i3pza2lgadc-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ranlib -DCMAKE_AR=/nix/store/rnhh2n9bmabrjm61sa2w4i3pza2lgadc-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ar -DCMAKE_C_COMPILER=aarch64-unknown-linux-gnu-gcc -DCMAKE_CXX_COMPILER=aarch64-unknown-linux-gnu-g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ljxpsmnzi8h9f02nh0byxvis2ql3cyys-vulkan-loader-aarch64-unknown-linux-gnu-1.3.211.0 -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/izzs5b3l9g5s4xyvhdh21w63b8wsnnj2-vulkan-headers-aarch64-unknown-linux-gnu-1.3.211.0/include -DSYSCONFDIR=/run/opengl-driver/share -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=aarch64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64 
-- The C compiler identification is GNU 9.3.0
-- The CXX compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/aywldli8wshw2wfx0ryx14rq8ljlvfwk-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/aywldli8wshw2wfx0ryx14rq8ljlvfwk-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
********************************************************************************
* NOTE: Not adding target to run update_deps.py automatically.                 *
********************************************************************************
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Found VulkanHeaders: /nix/store/izzs5b3l9g5s4xyvhdh21w63b8wsnnj2-vulkan-headers-aarch64-unknown-linux-gnu-1.3.211.0/include  
-- Found VulkanRegistry: /nix/store/izzs5b3l9g5s4xyvhdh21w63b8wsnnj2-vulkan-headers-aarch64-unknown-linux-gnu-1.3.211.0/share/vulkan/registry  
-- Detected Vulkan Version 1.3.211
-- Found PkgConfig: /nix/store/f557q3qcn2zqyvbcs8xdaspgxm6y3j0w-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config (found version "0.29.2") 
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
-- Found xcb: /nix/store/4hcphzrzz1hk4yzqdn12l4spadhmqprs-libxcb-aarch64-unknown-linux-gnu-1.14-dev/include  
-- Found X11: /nix/store/w3q556a6rixxr25ix8zvawqvwbjydhnc-xorgproto-aarch64-unknown-linux-gnu-2021.5/include   
-- Looking for XOpenDisplay in /nix/store/1zgl9zm9ikna1xkaljfnc7nd305mmk30-libX11-aarch64-unknown-linux-gnu-1.7.2/lib/libX11.so
-- Looking for XOpenDisplay in /nix/store/1zgl9zm9ikna1xkaljfnc7nd305mmk30-libX11-aarch64-unknown-linux-gnu-1.7.2/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
Package libffi was not found in the pkg-config search path.
Perhaps you should add the directory containing `libffi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libffi', required by 'wayland-client', not found
-- Found WAYLAND_CLIENT: /nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-client.so  
-- Found WAYLAND_SERVER: /nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-server.so  
-- Found WAYLAND_EGL: /nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-egl.so  
-- Found WAYLAND_CURSOR: /nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-cursor.so  
-- Found WAYLAND: /nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-client.so;/nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-server.so;/nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-egl.so;/nix/store/2pnbgkcpc8q7m7c9k0519nxrgcmk3lwd-wayland-aarch64-unknown-linux-gnu-1.20.0/lib/libwayland-cursor.so  
-- Looking for secure_getenv
-- Looking for secure_getenv - found
-- Looking for __secure_getenv
-- Looking for __secure_getenv - not found
WARNING: VulkanLoader_generated_source target requires python 3
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/aywldli8wshw2wfx0ryx14rq8ljlvfwk-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-gcc
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j8 -l8 SHELL=/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash
[  5%] Building C object loader/CMakeFiles/asm_offset.dir/asm_offset.c.o
[ 10%] Linking C executable asm_offset
[ 10%] Built target asm_offset
[ 15%] Generating gen_defines.asm
/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash: line 1: asm_offset: command not found
make[2]: *** [loader/CMakeFiles/loader_asm_gen_files.dir/build.make:73: loader/gen_defines.asm] Error 127
make[1]: *** [CMakeFiles/Makefile2:154: loader/CMakeFiles/loader_asm_gen_files.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
Probably an upstream issue, but just wanted to note it here for reference anyway. AFAICT it seems to build asm_offset for the host platform, while it should be built for the build platform.
