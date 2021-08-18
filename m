From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: 0.9.3 -> 1.0.0
Date: Wed, 18 Aug 2021 03:01:40 +0000
Message-ID: <134537.c900775707@nixpkgs.nixlore.dev>
In-Reply-To: <134537@nixpkgs.nixlore.dev>
References: <134537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134537#issuecomment-900775707
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134537` at ea300d1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- shattered-pixel-dungeon

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:58:3:
```
   |
58 |   buildPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 134537` at ea300d1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- shattered-pixel-dungeon
