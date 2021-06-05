From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depotdownloader: init at 2.4.1
Date: Sat, 05 Jun 2021 19:38:32 +0000
Message-ID: <125833.c855286107@nixpkgs.nixlore.dev>
In-Reply-To: <125833@nixpkgs.nixlore.dev>
References: <125833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125833#issuecomment-855286107
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125833` at 78d905eb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- depotdownloader

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/depotdownloader/default.nix:37:5:
```
   |
37 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/misc/depotdownloader/default.nix:25:5:
```
   |
25 |     buildPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 125833` at 78d905eb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- depotdownloader

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/depotdownloader/default.nix:37:5:
```
   |
37 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/misc/depotdownloader/default.nix:25:5:
```
   |
25 |     buildPhase = ''
   |     ^
```
