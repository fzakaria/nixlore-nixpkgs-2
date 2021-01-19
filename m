From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: pkgs.pkgconfig -> pkgs.pkg-config, move pkgconfig to alias.nix
Date: Tue, 19 Jan 2021 08:09:02 +0000
Message-ID: <109887.c762673949@nixpkgs.nixlore.dev>
In-Reply-To: <109887@nixpkgs.nixlore.dev>
References: <109887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109887#issuecomment-762673949
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

last two failures are from from not meeting `requireFile` requirements
```
https://github.com/NixOS/nixpkgs/pull/109887

1 package marked as broken and skipped:
rapcad

2 packages failed to build:
houdini quartus-prime-lite

46 packages built:
appimage-run arduino-ci arduino-cli bitscope.chart bitscope.console bitscope.display bitscope.dso bitscope.logic bitscope.meter bitscope.proto bitscope.server blas-reference clonehero cloudcompare conda dropbox dropbox-cli esphome fahclient flutter flutter-beta flutter-dev hover left4gore-bin libsForQt5.dxflib libsForQt512.dxflib libsForQt514.dxflib libtensorflow-bin lightworks mate.caja-dropbox pkgconfig pkgconfigUpstream platformio plex python37Packages.fenics python37Packages.goocalendar python38Packages.fenics python38Packages.goocalendar python39Packages.fenics python39Packages.goocalendar radare2-cutter saga sidequest tryton vmware-horizon-client zulip
```
