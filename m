From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] add desktopitems
Date: Sat, 07 Aug 2021 18:56:44 +0000
Message-ID: <133038.c894693485@nixpkgs.nixlore.dev>
In-Reply-To: <133038@nixpkgs.nixlore.dev>
References: <133038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133038#issuecomment-894693485
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133038` at 22f37f4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dhewm3
- quakespasm

--------

Result of `nixpkgs-review pr 133038` at 22f37f4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dhewm3
- gzdoom
- quakespasm

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/gzdoom/default.nix:90:7:
```
   |
90 |       license = licenses.gpl3;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/dhewm3/default.nix:41:5:
```
   |
41 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/games/dhewm3/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/games/quakespasm/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
