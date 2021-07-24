From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackshades: 1.1.1 -> 1.3.1
Date: Sat, 24 Jul 2021 15:00:13 +0000
Message-ID: <131315.c886065004@nixpkgs.nixlore.dev>
In-Reply-To: <131315@nixpkgs.nixlore.dev>
References: <131315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131315#issuecomment-886065004
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131315` at 4b7f4aed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- blackshades

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/games/blackshades/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/blackshades/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 131315` at 4b7f4aed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- blackshades
