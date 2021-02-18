From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: 1.16.5r457 -> 1.16.5r484
Date: Thu, 18 Feb 2021 01:09:09 +0000
Message-ID: <113536.c780962726@nixpkgs.nixlore.dev>
In-Reply-To: <113536@nixpkgs.nixlore.dev>
References: <113536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113536#issuecomment-780962726
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113536` at 11bdc238 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- papermc <https://gist.github.com/bc1147843df44f441d6d6bcca6f75e2e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/papermc/default.nix:18:3:
```
   |
18 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/papermc/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113536` at 11bdc238 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- papermc <https://gist.github.com/b3e69e97d874767279611d8655bd7969>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/papermc/default.nix:18:3:
```
   |
18 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/papermc/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
