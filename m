From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport 21.05] shattered-pixel-dungeon: 0.9.2 -> 0.9.3
Date: Thu, 10 Jun 2021 09:25:01 +0000
Message-ID: <126456.c858463519@nixpkgs.nixlore.dev>
In-Reply-To: <126456@nixpkgs.nixlore.dev>
References: <126456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126456#issuecomment-858463519
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126456` at 57c0c110 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- shattered-pixel-dungeon

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:68:3:
```
   |
68 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/shattered-pixel-dungeon/default.nix:59:3:
```
   |
59 |   buildPhase = ''
   |   ^
```
