From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2 -> 8, overhaul tests
Date: Thu, 12 Aug 2021 00:52:57 +0000
Message-ID: <133556.c897263084@nixpkgs.nixlore.dev>
In-Reply-To: <133556@nixpkgs.nixlore.dev>
References: <133556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133556#issuecomment-897263084
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133556` at 5a9bfc5c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- graphene-hardened-malloc

  3 suggestions:

- warning: unused-argument

Unused argument: `writeScript`.
Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:1:35:
```
  |
1 | { lib, stdenv, fetchurl, python3, writeScript, runCommand }:
  |                                   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:16:3:
```
   |
16 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133556` at 5a9bfc5c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- graphene-hardened-malloc

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `writeScript`.
Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:1:35:
```
  |
1 | { lib, stdenv, fetchurl, python3, writeScript, runCommand }:
  |                                   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:16:3:
```
   |
16 |   checkPhase = ''
   |   ^
```
