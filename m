From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.98 -> 0.99
Date: Sun, 21 Feb 2021 19:05:15 +0000
Message-ID: <113905.c782908356@nixpkgs.nixlore.dev>
In-Reply-To: <113905@nixpkgs.nixlore.dev>
References: <113905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113905#issuecomment-782908356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113905` at b7bab58b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- msitools <https://gist.github.com/e7a51846853a1357fcd1869382e882ba>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/msitools/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/msitools/default.nix:24:5:
```
   |
24 |     license = [ licenses.gpl2 licenses.lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/msitools/default.nix:24:5:
```
   |
24 |     license = [ licenses.gpl2 licenses.lgpl21 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 113905` at b7bab58b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- msitools <https://gist.github.com/e5f5ff67684f80d84c023aa75924e775>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/msitools/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/msitools/default.nix:24:5:
```
   |
24 |     license = [ licenses.gpl2 licenses.lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/msitools/default.nix:24:5:
```
   |
24 |     license = [ licenses.gpl2 licenses.lgpl21 ];
   |     ^
```
