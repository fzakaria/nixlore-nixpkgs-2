From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: 0.9.1d -> 0.9.2
Date: Mon, 01 Mar 2021 15:53:11 +0000
Message-ID: <114760.c788057387@nixpkgs.nixlore.dev>
In-Reply-To: <114760@nixpkgs.nixlore.dev>
References: <114760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114760#issuecomment-788057387
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114760` at 1cb701f5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- shattered-pixel-dungeon <https://gist.github.com/6e5685136e816cbb197b60bbd0c5b8bc>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:59:3:
```
   |
59 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:68:3:
```
   |
68 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/shattered-pixel-dungeon/default.nix:84:5:
```
   |
84 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114760` at 1cb701f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- shattered-pixel-dungeon <https://gist.github.com/8d8423dcbf509bbce5a847b42e608cbe>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:59:3:
```
   |
59 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:68:3:
```
   |
68 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/shattered-pixel-dungeon/default.nix:84:5:
```
   |
84 |     license = licenses.gpl3;
   |     ^
```
