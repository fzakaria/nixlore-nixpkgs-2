From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: 4.8.4 -> 4.8.6
Date: Thu, 22 Apr 2021 22:09:55 +0000
Message-ID: <120269.c825216095@nixpkgs.nixlore.dev>
In-Reply-To: <120269@nixpkgs.nixlore.dev>
References: <120269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120269#issuecomment-825216095
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120269` at 54967cb4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.nemo

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/nemo/default.nix:65:5:
```
   |
65 |     license = [ licenses.gpl2 licenses.lgpl2 ];
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/cinnamon/nemo/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/nemo/default.nix:65:5:
```
   |
65 |     license = [ licenses.gpl2 licenses.lgpl2 ];
   |     ^
```
