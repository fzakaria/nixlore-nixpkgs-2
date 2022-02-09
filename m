From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 09 Feb 2022 13:59:34 +0000
Message-ID: <141883.c1033789979@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1033789979
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me 0__o
```
$ nix build ./nixpkgs#qt6.qtbase --print-build-logs
[ ... ]
qtbase> patching output paths in /nix/store/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev/lib/cmake ...
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh eval qtCompatVersion=6.2.2
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh eval QT_MODULE_NAME=QTBASE
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh eval NIX_OUT_PATH=/nix/store/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh eval NIX_DEV_PATH=/nix/store/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh eval NIX_BIN_PATH=/nix/store/yzjasqlsl9sqs60p9rbrmn3mcxnh25hi-qtbase-6.2.2-bin
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh eval REGEX_FILE=/nix/store/iyg8dphi31la9vg7v9nb7dfxgyc6lg56-patch-cmake-files.regex.>
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh: patching 536 files
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh: debug:
qtbase>   REGEX_FILE = /nix/store/iyg8dphi31la9vg7v9nb7dfxgyc6lg56-patch-cmake-files.regex.diff
qtbase>   qtCompatVersion = 6.2.2
qtbase>   QT_MODULE_NAME = QTBASE
qtbase>   NIX_OUT_PATH = /nix/store/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2
qtbase>   NIX_DEV_PATH = /nix/store/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev
qtbase>   NIX_BIN_PATH = /nix/store/yzjasqlsl9sqs60p9rbrmn3mcxnh25hi-qtbase-6.2.2-bin
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh: build regex
qtbase> /nix/store/1zigq9zhbx4avmx2nmxn11lakfxiqf3k-patch-cmake-files.sh: regex:
qtbase> s/^# Compute the installation prefix relative to this file\.\n.*?set\(_IMPORT_PREFIX ""\)\nendif\(\)/set(_QTBASE_NIX_OUT "\/nix\/store\/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2")\nset(_QTBASE_NIX_DEV "\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev")\nset(_QTBASE_NIX_BIN "\/nix\/store\/yzjasqlsl9sqs60p9rbrmn3mcxnh25hi-qtbase-6.2.2-bin")/s;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?include/\${_QTBASE_NIX_DEV}\/include/g;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?libexec/\${_QTBASE_NIX_OUT}\/libexec/g;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?lib/\${_QTBASE_NIX_OUT}\/lib/g;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?plugins/\${_QTBASE_NIX_BIN}\/lib\/qt-6.2.2\/plugins/g;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?bin/\${_QTBASE_NIX_DEV}\/bin/g;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\${_QTBASE_NIX_DEV}\/mkspecs/g;
qtbase> s/\${_IMPORT_PREFIX}\/(\.\/)?qml/\${_QTBASE_NIX_OUT}\/lib\/qt-6.2.2\/lib\/qml/g;
qtbase> s/set\(_IMPORT_PREFIX\)/set(_QTBASE_NIX_OUT)\nset(_QTBASE_NIX_DEV)\nset(_QTBASE_NIX_BIN)/g;
qtbase> s/\${QtBase_SOURCE_DIR}\/libexec/\${QtBase_BINARY_DIR}\/libexec/g;
qtbase> s/\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\${INSTALL_LIBEXECDIR}/\/nix\/store\/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2\/libexec/g;
qtbase> s/\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\${INSTALL_BINDIR}/\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev\/bin/g;
qtbase> s/\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\${INSTALL_DOCDIR}/\/nix\/store\/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2\/share\/doc/g;
qtbase> s/\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\${INSTALL_LIBDIR}/\/nix\/store\/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2\/lib/g;
qtbase> s/\${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}\/\${INSTALL_MKSPECSDIR}/\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev\/mkspecs/g;
qtbase> s/\${CMAKE_CURRENT_LIST_DIR}\/\.\.\/mkspecs/\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev\/mkspecs/g;
qtbase> s/\${CMAKE_CURRENT_BINARY_DIR}\/mkspecs/\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev\/mkspecs/g;
qtbase> s/(  INTERFACE_INCLUDE_DIRECTORIES )/  INTERFACE_LINK_DIRECTORIES "\${_QTBASE_NIX_OUT}\/lib"\n\1/gs;
qtbase> s/\${CMAKE_CURRENT_LIST_DIR}\/\.\.\/mkspecs/\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev\/mkspecs/g;
qtbase> s/\${CMAKE_CURRENT_BINARY_DIR}\/mkspecs/\/nix\/store\/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev\/mkspecs/g;
qtbase> patching output paths in /nix/store/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev/lib/cmake done
qtbase> writing /nix/store/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev/bin/qt.conf
qtbase> verify that all _IMPORT_PREFIX are replaced in /nix/store/41spflm6n8lfgky7k37c71fl2vv3bi6y-qtbase-6.2.2-dev/lib/cmake
qtbase> verify that all _IMPORT_PREFIX are replaced done

$ nix-build nixpkgs/ -A qt6.qtbase 
/nix/store/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2

$ ls /nix/store/8mla2zz46l6lfgb9ma9bb5z70h8sj26g-qtbase-6.2.2/lib/
libQt6Concurrent.prl                   libQt6Network.so.6.2.2
libQt6Concurrent.so                    libQt6OpenGL.prl
libQt6Concurrent.so.6                  libQt6OpenGL.so
libQt6Concurrent.so.6.2.2              libQt6OpenGL.so.6
libQt6Core.prl                         libQt6OpenGL.so.6.2.2
libQt6Core.so                          libQt6OpenGLWidgets.prl
libQt6Core.so.6                        libQt6OpenGLWidgets.so
libQt6Core.so.6.2.2                    libQt6OpenGLWidgets.so.6
libQt6DBus.prl                         libQt6OpenGLWidgets.so.6.2.2
libQt6DBus.so                          libQt6PrintSupport.prl
libQt6DBus.so.6                        libQt6PrintSupport.so
libQt6DBus.so.6.2.2                    libQt6PrintSupport.so.6
libQt6DeviceDiscoverySupport.a         libQt6PrintSupport.so.6.2.2
libQt6DeviceDiscoverySupport.prl       libQt6Sql.prl
libQt6EglFSDeviceIntegration.prl       libQt6Sql.so
libQt6EglFSDeviceIntegration.so        libQt6Sql.so.6
libQt6EglFSDeviceIntegration.so.6      libQt6Sql.so.6.2.2
libQt6EglFSDeviceIntegration.so.6.2.2  libQt6Test.prl
libQt6EglFsKmsSupport.prl              libQt6Test.so
libQt6EglFsKmsSupport.so               libQt6Test.so.6
libQt6EglFsKmsSupport.so.6             libQt6Test.so.6.2.2
libQt6EglFsKmsSupport.so.6.2.2         libQt6Widgets.prl
libQt6FbSupport.a                      libQt6Widgets.so
libQt6FbSupport.prl                    libQt6Widgets.so.6
libQt6Gui.prl                          libQt6Widgets.so.6.2.2
libQt6Gui.so                           libQt6XcbQpa.prl
libQt6Gui.so.6                         libQt6XcbQpa.so
libQt6Gui.so.6.2.2                     libQt6XcbQpa.so.6
libQt6InputSupport.a                   libQt6XcbQpa.so.6.2.2
libQt6InputSupport.prl                 libQt6Xml.prl
libQt6KmsSupport.a                     libQt6Xml.so
libQt6KmsSupport.prl                   libQt6Xml.so.6
libQt6Network.prl                      libQt6Xml.so.6.2.2
libQt6Network.so                       metatypes
libQt6Network.so.6

$ cat /etc/nix/nix.conf 
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
build-users-group = nixbld
max-jobs = 40
cores = 32
sandbox = true
extra-sandbox-paths = 
substituters = https://cache.nixos.org/
trusted-substituters = 
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
auto-optimise-store = true
require-sigs = true
trusted-users = root @wheel jon nixpkgs-update tim jtojnar hydra-queue-runner
allowed-users = *
builders =
system-features = nixos-test benchmark big-parallel kvm
sandbox-fallback = false
experimental-features = nix-command flakes
keep-outputs = true
keep-derivations = true
```
ideally `patch-cmake-files.sh` should run before `configurePhase` ...

if you want to debug this, in `nixpkgs/pkgs/development/libraries/qt-6/modules/qtbase.nix`
set `splitBuildInstallEnabled = true;`
and copy-paste the `postFixup` to the second `stdenv.mkDerivation`

edit: fixed by removing patch-cmake-files-sh from buildInputs (thx alex)
