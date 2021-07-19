From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 0.9.5 -> 0.9.6
Date: Mon, 19 Jul 2021 22:08:05 +0000
Message-ID: <130668.c882893346@nixpkgs.nixlore.dev>
In-Reply-To: <130668@nixpkgs.nixlore.dev>
References: <130668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130668#issuecomment-882893346
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130668` at 991c27d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bazarr

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/bazarr/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130668` at 991c27d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bazarr

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/bazarr/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
