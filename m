From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.vadimcn.vscode-lldb: build failed
Date: Tue, 02 Nov 2021 08:48:58 +0000
Message-ID: <144208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144208
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`vscode-extensions.vadimcn.vscode-lldb` fails to build on nixos-unstable.

Not sure if it is related to #125183

### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch on NixOS/nixpkgs/nixos-unstable branch, revision b165ce0c4efbb74246714b5c66b6bcdce8cde175
2. Build `vscode-extensions.vadimcn.vscode-lldb`
3. See error

### Expected behavior
The build succeed.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Log dump by `nix log /nix/store/7d95r28mc4hld2crp069ghpa2f881bjs-vscode-extension-vadimcn-vscode-lldb-1.6.8.drv`
```
Log dump by `nix log /nix/store/7d95r28mc4hld2crp069ghpa2f881bjs-vscode-extension-vadimcn-vscode-lldb-1.6.8.drv`

@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rs2wxqnmzbwq1smkcavplbdp18x5n8w2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/lfx8vn5iarkl3d5b0ayf5avi7pk1sfqh-cmake-build-extension-only.patch
patching file CMakeLists.txt
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/share/doc/CodeLLDB -DCMAKE_INSTALL_INFODIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/include -DCMAKE_INSTALL_SBINDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/m4pb5iwyprawqk76zp41r8mccsc4wzc1-vscode-extension-vadimcn-vscode-lldb-1.6.8 -DVERSION_SUFFIX= 
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mVersion 1.6.8[0m
-- Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) 
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/g++ - skipped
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
build flags: -j16 -l16 SHELL=/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash vsix_bootstrap
[ 14%] [34m[1mGenerating extension.js[0m

> vscode-lldb@1.6.8 webpack /build/source/build
> webpack "--mode=production" "--stats=minimal" "--output-path=/build/source/build" "--output-filename=extension.js" "/build/source/extension/main.ts"

1 asset
39 modules
webpack 5.60.0 compiled [1m[32msuccessfully[39m[22m in 4641 ms

┌───────────────────────────────────────────────────────────────┐
│                   [33m npm update check failed [39m                   │
│              Try running with [36msudo[39m or get access              │
│             to the local update config store via              │
│[36m sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config [39m│
└───────────────────────────────────────────────────────────────┘
[ 14%] Built target extension
[ 28%] [34m[1mCopying /build/source/CHANGELOG.md to /build/source/build/CHANGELOG.md[0m
[ 42%] [34m[1mCopying /build/source/syntaxes/disassembly.json to /build/source/build/syntaxes/disassembly.json[0m
[ 57%] [34m[1mCopying /build/source/README.md to /build/source/build/README.md[0m
[ 71%] [34m[1mCopying /build/source/images/lldb.png to /build/source/build/images/lldb.png[0m
[ 85%] [34m[1mCopying /build/source/images/user.svg to /build/source/build/images/user.svg[0m
[100%] [34m[1mCopying /build/source/images/users.svg to /build/source/build/images/users.svg[0m

> vscode-lldb@1.6.8 vsce /build/source/build
> vsce "package" "--baseContentUrl" "https://github.com/vadimcn/vscode-lldb/blob/v1.6.8" "--baseImagesUrl" "https://github.com/vadimcn/vscode-lldb/raw/v1.6.8" "-o" "/build/source/build/codelldb-bootstrap.vsix"

[43m[30m WARNING [39m[49m LICENSE.md or LICENSE.txt not found
[1G[0JDo you want to continue? [y/N] [32G
┌───────────────────────────────────────────────────────────────┐
│                   [33m npm update check failed [39m                   │
│              Try running with [36msudo[39m or get access              │
│             to the local update config store via              │
│[36m sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config [39m│
└───────────────────────────────────────────────────────────────┘
[100%] Built target vsix_bootstrap
@nix { "action": "setPhase", "phase": "installPhase" }
installing
unzip:  cannot find or open ./codelldb-bootstrap.vsix, ./codelldb-bootstrap.vsix.zip or ./codelldb-bootstrap.vsix.ZIP.

```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.73, NixOS, 21.05.20211019.8fe3b97 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: vscode-extensions.vadimcn.vscode-lldb
# a list of nixos modules affected by the problem
module:
```
Cc: @oxalica

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144208
