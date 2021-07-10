From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: 5.0.0 -> 5.0.3
Date: Sat, 10 Jul 2021 18:40:57 +0000
Message-ID: <129866.c877684531@nixpkgs.nixlore.dev>
In-Reply-To: <129866@nixpkgs.nixlore.dev>
References: <129866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129866#issuecomment-877684531
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129866` at 43ab29e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.nemo

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/cinnamon/nemo/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/nemo/default.nix:70:5:
```
   |
70 |     license = [ licenses.gpl2 licenses.lgpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/nemo/default.nix:70:5:
```
   |
70 |     license = [ licenses.gpl2 licenses.lgpl2 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 129866` at 43ab29e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.nemo
