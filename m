From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon, matrix-nio: update
Date: Sun, 01 Nov 2020 00:29:47 +0000
Message-ID: <102278.c720007094@nixpkgs.nixlore.dev>
In-Reply-To: <102278@nixpkgs.nixlore.dev>
References: <102278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102278#issuecomment-720007094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102278` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mirage-im

  4 packages built:

- pantalaimon
- python37Packages.matrix-nio
- python38Packages.matrix-nio
- weechatScripts.weechat-matrix
```
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install flags: SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/xyy16jlnxslx7k7a0b5dh8y907w8i0xv-mirage-0.5.2/share/gsettings-schemas/mirage-0.5.2/glib-2.0/schemas/ install
Makefile:835: warning: overriding recipe for target 'install_icons256'
Makefile:817: warning: ignoring old recipe for target 'install_icons256'
Makefile:839: warning: overriding recipe for target 'uninstall_icons256'
Makefile:821: warning: ignoring old recipe for target 'uninstall_icons256'
/nix/store/ng34kqybg1478g13i1kfa7328bx8q0mm-qtbase-5.12.7-dev/bin/qmake -install qinstall /private/tmp/nix-build-mirage-0.5.2.drv-0/source/extra/linux/mirage.png /nix/store/xyy16jlnxslx7k7a0b5dh8y907w8i0xv-mirage-0.5.2/share/icons/hicolor/256x256/apps/mirage.png
/nix/store/ng34kqybg1478g13i1kfa7328bx8q0mm-qtbase-5.12.7-dev/bin/qmake -install qinstall /private/tmp/nix-build-mirage-0.5.2.drv-0/source/extra/linux/mirage.desktop /nix/store/xyy16jlnxslx7k7a0b5dh8y907w8i0xv-mirage-0.5.2/share/applications/mirage.desktop

Builder called die: Cannot wrap '/nix/store/xyy16jlnxslx7k7a0b5dh8y907w8i0xv-mirage-0.5.2/bin/mirage' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/ngf3yppb3mg9z1d1x06p37k57ccz3711-hook/nix-support/setup-hook
136 wrapProgram /nix/store/ngf3yppb3mg9z1d1x06p37k57ccz3711-hook/nix-support/setup-hook
90 _callImplicitHook /nix/store/jrdnj4yvpp4f33bcac4hv1v7zcjpq8jq-stdenv-darwin/setup
106 _eval /nix/store/jrdnj4yvpp4f33bcac4hv1v7zcjpq8jq-stdenv-darwin/setup
49 runHook /nix/store/jrdnj4yvpp4f33bcac4hv1v7zcjpq8jq-stdenv-darwin/setup
1118 installPhase /nix/store/jrdnj4yvpp4f33bcac4hv1v7zcjpq8jq-stdenv-darwin/setup
1309 genericBuild /nix/store/jrdnj4yvpp4f33bcac4hv1v7zcjpq8jq-stdenv-darwin/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
