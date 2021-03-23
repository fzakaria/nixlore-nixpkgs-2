From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.xdis: 5.0.5 -> 5.0.8
Date: Tue, 23 Mar 2021 15:30:23 +0000
Message-ID: <117364.c804999649@nixpkgs.nixlore.dev>
In-Reply-To: <117364@nixpkgs.nixlore.dev>
References: <117364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117364#issuecomment-804999649
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117364` at 10cd7342 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.uncompyle6
- unrpa (python38Packages.unrpa)
- python38Packages.xdis
- python39Packages.xdis

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xdis/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/xdis/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 117364` at c0a37317 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.uncompyle6
- unrpa (python38Packages.unrpa)
- python38Packages.xdis
- python39Packages.xdis

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xdis/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
