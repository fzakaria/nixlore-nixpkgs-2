From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapi-generator-cli: Use headless jre
Date: Wed, 14 Apr 2021 12:05:15 +0000
Message-ID: <119405.c819466348@nixpkgs.nixlore.dev>
In-Reply-To: <119405@nixpkgs.nixlore.dev>
References: <119405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119405#issuecomment-819466348
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119405` at cf070262 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- openapi-generator-cli
- openapi-generator-cli-unstable

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/openapi-generator-cli/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/tools/networking/openapi-generator-cli/default.nix:1:57:
```
  |
1 | { callPackage, lib, stdenv, fetchurl, jre, makeWrapper, runCommand }:
  |                                                         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/openapi-generator-cli/unstable.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
