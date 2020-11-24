From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opustags: 1.4.0 -> 1.5.0
Date: Tue, 24 Nov 2020 17:48:08 +0000
Message-ID: <103484.c733136675@nixpkgs.nixlore.dev>
In-Reply-To: <103484@nixpkgs.nixlore.dev>
References: <103484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103484#issuecomment-733136675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103484` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- opustags
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/1fsrgivv08bdpq633psjknsvh3bby3b3-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/share/doc/opustags -DCMAKE_INSTALL_INFODIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/strip -DCMAKE_RANLIB=/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/ranlib -DCMAKE_AR=/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/18kxi579k7n2ba8h9vssxd0rvzzsjmz9-opustags-1.5.0  
-- The CXX compiler identification is Clang 7.1.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/b2qvdc4738nl7d8bn6d5gb6p9s34c78v-clang-wrapper-7.1.0/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: pkg-config (found version "0.29.2") 
-- Checking for module 'ogg'
--   Found ogg, version 1.3.4
-- Performing Test Iconv_IS_BUILT_IN
-- Performing Test Iconv_IS_BUILT_IN - Failed
-- Found Iconv: /nix/store/x3r5250ll1k97j6n7sn9k035wz9n7jnz-libiconv-osx-10.12.6/lib/libiconv.dylib  
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /tmp/nix-build-opustags-1.5.0.drv-0/source/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash
[35m[1mScanning dependencies of target ot[0m
[ 14%] [32mBuilding CXX object CMakeFiles/ot.dir/src/ogg.cc.o[0m
[ 28%] [32mBuilding CXX object CMakeFiles/ot.dir/src/cli.cc.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/ot.dir/src/opus.cc.o[0m
[ 57%] [32mBuilding CXX object CMakeFiles/ot.dir/src/system.cc.o[0m
[1m/tmp/nix-build-opustags-1.5.0.drv-0/source/src/system.cc:182:13: [0m[0;1;31merror: [0m[1mno member named 'st_mtim' in 'stat'[0m
        mtime = st.st_mtim; // more precise than st_mtime
[0;1;32m                ~~ ^
[0m1 error generated.
make[2]: *** [CMakeFiles/ot.dir/build.make:121: CMakeFiles/ot.dir/src/system.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:149: CMakeFiles/ot.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
