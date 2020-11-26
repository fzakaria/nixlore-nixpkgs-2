From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirage: 0.5.2 -> 0.6.4
Date: Thu, 26 Nov 2020 00:53:30 +0000
Message-ID: <99121.c734012572@nixpkgs.nixlore.dev>
In-Reply-To: <99121@nixpkgs.nixlore.dev>
References: <99121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99121#issuecomment-734012572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin:

```
clarative-5.12.7/lib/libQt5Qml.dylib /nix/store/qafg270zx0ih7rr18gxfvx0b8jb2dnfw-qtbase-5.12.7/lib/libQt5Network.dylib /nix/store/qafg270zx0ih7rr18gxfvx0b8jb2dnfw-qtbase-5.12.7/lib/libQt5Core.dylib -framework OpenGL -framework AGL
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install flags: SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/dkrwri1an9582pmpbz8c4250qdkzcmgc-mirage-0.5.2/share/gsettings-schemas/mirage-0.5.2/glib-2.0/schemas/ install
Makefile:835: warning: overriding recipe for target 'install_icons256'
Makefile:817: warning: ignoring old recipe for target 'install_icons256'
Makefile:839: warning: overriding recipe for target 'uninstall_icons256'
Makefile:821: warning: ignoring old recipe for target 'uninstall_icons256'
/nix/store/gzxz5xbx5bcvy5lvh8g9wv0871ipi9na-qtbase-5.12.7-dev/bin/qmake -install qinstall /private/tmp/nix-build-mirage-0.5.2.drv-0/source/extra/linux/mirage.png /nix/store/dkrwri1an9582pmpbz8c4250qdkzcmgc-mirage-0.5.2/share/icons/hicolor/256x256/apps/mirage.png
/nix/store/gzxz5xbx5bcvy5lvh8g9wv0871ipi9na-qtbase-5.12.7-dev/bin/qmake -install qinstall /private/tmp/nix-build-mirage-0.5.2.drv-0/source/extra/linux/mirage.desktop /nix/store/dkrwri1an9582pmpbz8c4250qdkzcmgc-mirage-0.5.2/share/applications/mirage.desktop

Builder called die: Cannot wrap '/nix/store/dkrwri1an9582pmpbz8c4250qdkzcmgc-mirage-0.5.2/bin/mirage' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/g5nqhchcnq9c9ym8ihqj8v5mbbibsa3x-hook/nix-support/setup-hook
136 wrapProgram /nix/store/g5nqhchcnq9c9ym8ihqj8v5mbbibsa3x-hook/nix-support/setup-hook
90 _callImplicitHook /nix/store/m40i7gdarksan1ax23vvwrq17p3pxjb3-stdenv-darwin/setup
106 _eval /nix/store/m40i7gdarksan1ax23vvwrq17p3pxjb3-stdenv-darwin/setup
49 runHook /nix/store/m40i7gdarksan1ax23vvwrq17p3pxjb3-stdenv-darwin/setup
1118 installPhase /nix/store/m40i7gdarksan1ax23vvwrq17p3pxjb3-stdenv-darwin/setup
1309 genericBuild /nix/store/m40i7gdarksan1ax23vvwrq17p3pxjb3-stdenv-darwin/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
