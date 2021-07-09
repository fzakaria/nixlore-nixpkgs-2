From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klavaro: 3.11 -> 3.13, espeak support
Date: Fri, 09 Jul 2021 10:40:28 +0000
Message-ID: <129707.c877091020@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707#issuecomment-877091020
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129707` at cea6b7c6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gtkdatabox
- klavaro

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtkdatabox/default.nix:19:5:
```
   |
19 |     license = lib.licenses.lgpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gtkdatabox/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 129707` at cea6b7c6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gtkdatabox
- klavaro

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtkdatabox/default.nix:19:5:
```
   |
19 |     license = lib.licenses.lgpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gtkdatabox/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
