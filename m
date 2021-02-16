From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: fix build
Date: Tue, 16 Feb 2021 14:51:13 +0000
Message-ID: <113316.c779886978@nixpkgs.nixlore.dev>
In-Reply-To: <113316@nixpkgs.nixlore.dev>
References: <113316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113316#issuecomment-779886978
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113316` at 637fcf25 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- j <https://gist.github.com/95b4622db2af4363b5f1b691aef141bf>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/j/default.nix:37:3:
```
   |
37 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/interpreters/j/default.nix:54:3:
```
   |
54 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/j/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113316` at 637fcf25 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- j <https://gist.github.com/96550d44ae0502e3fb67cfc2be0b4c6c>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/j/default.nix:37:3:
```
   |
37 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/interpreters/j/default.nix:54:3:
```
   |
54 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/j/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
