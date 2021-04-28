From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpytop: 1.0.63 -> 1.0.64
Date: Wed, 28 Apr 2021 05:06:01 +0000
Message-ID: <120974.c828146402@nixpkgs.nixlore.dev>
In-Reply-To: <120974@nixpkgs.nixlore.dev>
References: <120974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120974#issuecomment-828146402
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120974` at b5b575d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bpytop

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/bpytop/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/tools/system/bpytop/default.nix:1:63:
```
  |
1 | { lib, stdenv, python3Packages, fetchFromGitHub, makeWrapper, substituteAll }:
  |                                                               ^
```
--------

Result of `nixpkgs-review pr 120974` at b5b575d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bpytop

  2 suggestions:

- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/tools/system/bpytop/default.nix:1:63:
```
  |
1 | { lib, stdenv, python3Packages, fetchFromGitHub, makeWrapper, substituteAll }:
  |                                                               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/bpytop/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
