From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {optifine,fabric-installer}: init
Date: Fri, 09 Jul 2021 03:12:37 +0000
Message-ID: <129708.c876880628@nixpkgs.nixlore.dev>
In-Reply-To: <129708@nixpkgs.nixlore.dev>
References: <129708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129708#issuecomment-876880628
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129708` at 558d864f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- fabric-installer
- optifine

--------

Result of `nixpkgs-review pr 129708` at 558d864f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- fabric-installer
- optifine

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/games/minecraft/optifine/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/games/minecraft/fabric-installer/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
