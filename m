From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.vadimcn.vscode-lldb fails to build
Date: Tue, 07 Jun 2022 11:44:36 +0000
Message-ID: <176697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176697
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#vscode-extensions.vadimcn.vscode-lldb`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/r76hx9v55jy9qw26fw714k53klinpj43-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/lfx8vn5iarkl3d5b0ayf5avi7pk1sfqh-cmake-build-extension-only.patch
patching file CMakeLists.txt
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/doc/CodeLLDB -DCMAKE_INSTALL_INFODIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/include -DCMAKE_INSTALL_SBINDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/yi49nzrh4qczbrra3xlgw914hajs401g-vscode-extension-vadimcn-vscode-lldb-1.6.10 -DVERSION_SUFFIX= 
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mVersion 1.6.10[0m
-- Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) 
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /build/source/build/debuggee
-- Configuring done
-- Generating done
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_NAME_DIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025
    CMAKE_SKIP_BUILD_RPATH

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 -l8 SHELL=/nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/bash vsix_bootstrap
[ 14%] [34m[1mGenerating extension.js[0m

make[3]: *** [CMakeFiles/extension.dir/build.make:87: extension.js] Error 243
make[2]: *** [CMakeFiles/Makefile2:176: CMakeFiles/extension.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:264: CMakeFiles/vsix_bootstrap.dir/rule] Error 2
make: *** [Makefile:231: vsix_bootstrap] Error 2
```
### Additional context
Stopped working in the past couple of days; not sure exactly when.

### Notify maintainers

@nigelgbanks

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220529.b62ada4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager, nixos"`
 - channels(nick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176697
