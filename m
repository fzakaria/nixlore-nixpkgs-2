From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numix-icons-theme{,-circle,-square}: {20.06.07,20.09.19,20.09.19}-> 21.04.14
Date: Wed, 14 Apr 2021 20:22:50 +0000
Message-ID: <119455.c819807353@nixpkgs.nixlore.dev>
In-Reply-To: <119455@nixpkgs.nixlore.dev>
References: <119455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119455#issuecomment-819807353
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119455` at fe38ef08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- canta-theme
- numix-icon-theme
- numix-icon-theme-circle
- numix-icon-theme-square
- zafiro-icons

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/numix-icon-theme-circle/default.nix:40:5:
```
   |
40 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/numix-icon-theme/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/numix-icon-theme-square/default.nix:40:5:
```
   |
40 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/numix-icon-theme/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 119455` at e083280f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- canta-theme
- numix-icon-theme
- numix-icon-theme-circle
- numix-icon-theme-square
- zafiro-icons
