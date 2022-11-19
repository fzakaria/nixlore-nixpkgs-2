From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qimgv` fails to build
Date: Sat, 19 Nov 2022 00:39:33 +0000
Message-ID: <201830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201830
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `qimgv` with `nix-build -A qimgv`

### Build log
```
this derivation will be built:
  /nix/store/i2csllpj432py0926n36q1rafqjm0y76-qimgv-1.0.2.drv
building '/nix/store/i2csllpj432py0926n36q1rafqjm0y76-qimgv-1.0.2.drv'...
qtPreHook
unpacking sources
unpacking source archive /nix/store/45z411iy32q5khdyfrc91jqbskqkxrd1-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/share/doc/qimgv -DCMAKE_INSTALL_INFODIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2
-- The CXX compiler identification is GNU 11.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build configuration: Release
-- Plugin dir: /nix/store/cp315aclfkdv52wb7as76wry9icax9zj-qimgv-1.0.2/lib/qimgv
-- Qt Version: 5.15.7
-- Found PkgConfig: /nix/store/nyjxcn992aqcm00l7i1hw3fjqk6281n7-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'exiv2'
--   Found exiv2, version 0.27.5
-- Found OpenCV: / (found version "4.6.0") found components: core imgproc
-- Checking for module 'mpv'
--   Found mpv, version 2.0.0
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j16 SHELL=/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash
[  1%] Automatic MOC and UIC for target player_mpv
[  2%] Automatic MOC and UIC for target qimgv
[  2%] Built target player_mpv_autogen
[  5%] Building CXX object plugins/player_mpv/CMakeFiles/player_mpv.dir/player_mpv_autogen/mocs_compilation.cpp.o
[  5%] Building CXX object plugins/player_mpv/CMakeFiles/player_mpv.dir/src/videoplayermpv.cpp.o
[  5%] Building CXX object plugins/player_mpv/CMakeFiles/player_mpv.dir/src/mpvwidget.cpp.o
[  5%] Building CXX object plugins/player_mpv/CMakeFiles/player_mpv.dir/src/videoplayer.cpp.o
/build/source/plugins/player_mpv/src/mpvwidget.cpp: In member function 'virtual void MpvWidget::initializeGL()':
/build/source/plugins/player_mpv/src/mpvwidget.cpp:72:77: error: too many initializers for 'mpv_opengl_init_params'
   72 |     mpv_opengl_init_params gl_init_params{get_proc_address, nullptr, nullptr};
      |                                                                             ^
AutoMoc: /build/source/qimgv/gui/customwidgets/thumbnailview.h:159: Warning: Class ThumbnailView implements the interface IDirectoryView but does not list it in Q_INTERFACES. qobject_cast to IDirectoryView will not work!
make[2]: *** [plugins/player_mpv/CMakeFiles/player_mpv.dir/build.make:104: plugins/player_mpv/CMakeFiles/player_mpv.dir/src/mpvwidget.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:259: plugins/player_mpv/CMakeFiles/player_mpv.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  5%] Built target qimgv_autogen
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/i2csllpj432py0926n36q1rafqjm0y76-qimgv-1.0.2.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/plugins/player_mpv/src/mpvwidget.cpp:72:77: error: too many initializers for 'mpv_opengl_init_params'
       >    72 |     mpv_opengl_init_params gl_init_params{get_proc_address, nullptr, nullptr};
       >       |                                                                             ^
       > AutoMoc: /build/source/qimgv/gui/customwidgets/thumbnailview.h:159: Warning: Class ThumbnailView implements the interface IDirectoryView but does not list it in Q_INTERFACES. qobject_cast to IDirectoryView willnot work!
       > make[2]: *** [plugins/player_mpv/CMakeFiles/player_mpv.dir/build.make:104: plugins/player_mpv/CMakeFiles/player_mpv.dir/src/mpvwidget.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:259: plugins/player_mpv/CMakeFiles/player_mpv.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [  5%] Built target qimgv_autogen
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/i2csllpj432py0926n36q1rafqjm0y76-qimgv-1.0.2.drv'.
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@cole-h

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 22.11 (Raccoon), 22.11.20221118.52b2ac8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(mathym): `"home-manager-22.05.tar.gz, unstable"`
 - nixpkgs: `/nix/store/p6xfpp6i1a2h4ia3v81d1r414v6a603i-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201830
