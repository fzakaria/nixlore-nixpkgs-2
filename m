From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbtools: 0.8.2 -> 0.9.3
Date: Wed, 12 May 2021 20:39:57 +0000
Message-ID: <122762.c840081939@nixpkgs.nixlore.dev>
In-Reply-To: <122762@nixpkgs.nixlore.dev>
References: <122762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122762#issuecomment-840081939
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122762` at 071caca2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mdbtools

  5 suggestions:

- warning: unused-argument

Unused argument: `libxslt`.
Near pkgs/tools/misc/mdbtools/default.nix:2:44:
```
  |
2 | , bison, flex, pkg-config, autoreconfHook, libxslt, makeWrapper
  |                                            ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/mdbtools/default.nix:29:5:
```
   |
29 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/misc/mdbtools/default.nix:2:53:
```
  |
2 | , bison, flex, pkg-config, autoreconfHook, libxslt, makeWrapper
  |                                                     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/mdbtools/default.nix:30:5:
```
   |
30 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/mdbtools/default.nix:29:5:
```
   |
29 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
