From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineLib: 1.2.9 -> 1.2.11
Date: Sun, 25 Apr 2021 21:52:05 +0000
Message-ID: <120641.c826395722@nixpkgs.nixlore.dev>
In-Reply-To: <120641@nixpkgs.nixlore.dev>
References: <120641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120641#issuecomment-826395722
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120641` at 1b800029 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vdrPlugins.xineliboutput

  6 packages built successfully:

- dvdstyler
- eaglemode
- quodlibet-xine
- quodlibet-xine-full
- xineLib
- xineUI

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/xine-lib/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, pkg-config, xorg, alsaLib, libGLU, libGL, aalib
  |                          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/xine-lib/default.nix:33:5:
```
   |
33 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/xine-lib/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/xine-lib/default.nix:33:5:
```
   |
33 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
