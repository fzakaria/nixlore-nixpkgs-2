From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libutp: init at unstable-2018-05-15
Date: Sun, 01 Aug 2021 17:45:29 +0000
Message-ID: <132315.c890560521@nixpkgs.nixlore.dev>
In-Reply-To: <132315@nixpkgs.nixlore.dev>
References: <132315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132315#issuecomment-890560521
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132315` at 5b7b7277 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libutp

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libutp/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132315` at 5b7b7277 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libutp

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libutp/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
