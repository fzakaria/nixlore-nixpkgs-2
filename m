From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knightos-scas: 0.4.6 -> 0.5.3, knightos-z80e: 0.5.0 -> 0.5.2
Date: Wed, 25 Nov 2020 10:52:23 +0000
Message-ID: <99272.c733631193@nixpkgs.nixlore.dev>
In-Reply-To: <99272@nixpkgs.nixlore.dev>
References: <99272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99272#issuecomment-733631193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99272` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- knightos-z80e

  1 package built:

- knightos-scas

knightos-z80e:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/hbfdi2l2k9fda240wv6i8gn8l036zg68-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/share/doc/z80e -DCMAKE_INSTALL_INFODIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xq42fng37rmy408s3l77g53ramk2qg6n-z80e-0.5.0 -Denable-sdl=YES 
-- The C compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/s3j2gpc2s7cdn2wafm192jfp9k8jfvhs-gcc-wrapper-9.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- The CXX compiler identification is GNU 9.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/s3j2gpc2s7cdn2wafm192jfp9k8jfvhs-gcc-wrapper-9.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- /build/source/libz80e/../CMake
CMake Warning (dev) at /nix/store/21cib7707fqxwg9xpjx0hfa5p9bx8hvh-cmake-3.18.4/share/cmake-3.18/Modules/FindPackageHandleStandardArgs.cmake:273 (message):
  The package name passed to `find_package_handle_standard_args` (SCAS) does
  not match the name of the calling package (Scas).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  CMake/FindScas.cmake:17 (find_package_handle_standard_args)
  libz80e/CMakeLists.txt:6 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Could NOT find SCAS (missing: SCAS_LIBRARIES) 
CMake Warning (dev) at /nix/store/21cib7707fqxwg9xpjx0hfa5p9bx8hvh-cmake-3.18.4/share/cmake-3.18/Modules/FindPackageHandleStandardArgs.cmake:273 (message):
  The package name passed to `find_package_handle_standard_args` (SCAS) does
  not match the name of the calling package (Scas).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  CMake/FindScas.cmake:17 (find_package_handle_standard_args)
  frontends/tui/CMakeLists.txt:8 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/21cib7707fqxwg9xpjx0hfa5p9bx8hvh-cmake-3.18.4/share/cmake-3.18/Modules/FindPackageHandleStandardArgs.cmake:273 (message):
  The package name passed to `find_package_handle_standard_args` (SCAS) does
  not match the name of the calling package (Scas).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  CMake/FindScas.cmake:17 (find_package_handle_standard_args)
  frontends/sdl/CMakeLists.txt:6 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
SCAS_LIBRARIES (ADVANCED)
    linked by target "z80e" in directory /build/source/frontends/libz80e
    linked by target "z80e-tui" in directory /build/source/frontends/tui
    linked by target "z80e-sdl" in directory /build/source/frontends/sdl

-- Generating done
CMake Warning:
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
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR


CMake Generate step failed.  Build files cannot be regenerated correctly.
```
