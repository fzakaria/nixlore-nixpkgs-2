From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pentobi: 18.4 -> 18.5
Date: Fri, 12 Mar 2021 14:19:08 +0000
Message-ID: <116034.c797518705@nixpkgs.nixlore.dev>
In-Reply-To: <116034@nixpkgs.nixlore.dev>
References: <116034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116034#issuecomment-797518705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116034` at 4745c284 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pentobi <https://gist.github.com/8fb8a962576d9d70628d7a6b46c8fa5f>

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/pentobi/default.nix:35:5:
```
   |
35 |     maintainers = [ ];
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/games/pentobi/default.nix:19:3:
```
   |
19 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/pentobi/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `gettext`.
Near pkgs/games/pentobi/default.nix:1:57:
```
  |
1 | { lib, mkDerivation, appstream, fetchFromGitHub, cmake, gettext, libxslt, librsvg, itstool
  |                                                         ^
```
- warning: unused-argument

Unused argument: `libxslt`.
Near pkgs/games/pentobi/default.nix:1:66:
```
  |
1 | { lib, mkDerivation, appstream, fetchFromGitHub, cmake, gettext, libxslt, librsvg, itstool
  |                                                                  ^
```
