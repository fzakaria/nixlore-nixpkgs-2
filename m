From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.1.5 -> 3.2.1
Date: Fri, 06 Nov 2020 22:22:10 +0000
Message-ID: <102667.c723326288@nixpkgs.nixlore.dev>
In-Reply-To: <102667@nixpkgs.nixlore.dev>
References: <102667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102667#issuecomment-723326288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102667` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- mtxclient
- nheko
- weechatScripts.weechat-matrix-bridge

  2 packages failed to build:

- mirage-im
- spectral

  11 packages built:

- gomuks
- mautrix-whatsapp
- olm
- pantalaimon
- purple-matrix
- python27Packages.python-olm
- python37Packages.matrix-nio
- python37Packages.python-olm
- python38Packages.matrix-nio
- python38Packages.python-olm
- weechatScripts.weechat-matrix

mirage-im
```
glibPreInstallPhase
installing
install flags: SHELL=/nix/store/7kzamk0abm530kkr5v106hnc3cfscwkc-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/w3sav4l4g3xbgzmacjpbyg94i8g123kd-mirage-0.5.2/share/gsettings-schemas/mirage-0.5.2/glib-2.0/schemas/ install
Makefile:835: warning: overriding recipe for target 'install_icons256'
Makefile:817: warning: ignoring old recipe for target 'install_icons256'
Makefile:839: warning: overriding recipe for target 'uninstall_icons256'
Makefile:821: warning: ignoring old recipe for target 'uninstall_icons256'
/nix/store/1cds90zgmmyiq9wgc3vzggf6gd5c3k4c-qtbase-5.12.7-dev/bin/qmake -install qinstall /private/tmp/nix-build-mirage-0.5.2.drv-0/source/extra/linux/mirage.png /nix/store/w3sav4l4g3xbgzmacjpbyg94i8g123kd-mirage-0.5.2/share/icons/hicolor/256x256/apps/mirage.png
/nix/store/1cds90zgmmyiq9wgc3vzggf6gd5c3k4c-qtbase-5.12.7-dev/bin/qmake -install qinstall /private/tmp/nix-build-mirage-0.5.2.drv-0/source/extra/linux/mirage.desktop /nix/store/w3sav4l4g3xbgzmacjpbyg94i8g123kd-mirage-0.5.2/share/applications/mirage.desktop

Builder called die: Cannot wrap '/nix/store/w3sav4l4g3xbgzmacjpbyg94i8g123kd-mirage-0.5.2/bin/mirage' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/asj54pn1fqjbwl4fz96g9pxs6qg01133-hook/nix-support/setup-hook
136 wrapProgram /nix/store/asj54pn1fqjbwl4fz96g9pxs6qg01133-hook/nix-support/setup-hook
90 _callImplicitHook /nix/store/ppm51552mnhgwbidf17nhzh5gkcncs9r-stdenv-darwin/setup
106 _eval /nix/store/ppm51552mnhgwbidf17nhzh5gkcncs9r-stdenv-darwin/setup
49 runHook /nix/store/ppm51552mnhgwbidf17nhzh5gkcncs9r-stdenv-darwin/setup
1118 installPhase /nix/store/ppm51552mnhgwbidf17nhzh5gkcncs9r-stdenv-darwin/setup
1309 genericBuild /nix/store/ppm51552mnhgwbidf17nhzh5gkcncs9r-stdenv-darwin/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for '/nix/store/73881hipjdgwypqsyxphw5cimnnq3y37-mirage-0.5.2.drv' failed with exit code 1
error: build of '/nix/store/73881hipjdgwypqsyxphw5cimnnq3y37-mirage-0.5.2.drv' failed
```
