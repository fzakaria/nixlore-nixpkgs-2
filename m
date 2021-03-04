From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20210201 -> 20210302
Date: Thu, 04 Mar 2021 02:41:44 +0000
Message-ID: <115036.c790243040@nixpkgs.nixlore.dev>
In-Reply-To: <115036@nixpkgs.nixlore.dev>
References: <115036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115036#issuecomment-790243040
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115036` at d255f8d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- papirus-icon-theme <https://gist.github.com/dcac7c2e07d74cfa03a9209d0a547edd>
- papirus-maia-icon-theme <https://gist.github.com/cf6d033ad936c3416f70e56f826188da>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/papirus-icon-theme/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/papirus-icon-theme/default.nix:39:5:
```
   |
39 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 115036` at 175797e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- papirus-icon-theme <https://gist.github.com/08c454b86ade9892139b28a8ecef203b>
- papirus-maia-icon-theme <https://gist.github.com/92f5e8c95990d041c0fecab6b098b785>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/papirus-icon-theme/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
