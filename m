From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-runners: unstable-2020-02-02 -> unstable-2021-07-28
Date: Mon, 09 Aug 2021 08:00:07 +0000
Message-ID: <133212.c895024980@nixpkgs.nixlore.dev>
In-Reply-To: <133212@nixpkgs.nixlore.dev>
References: <133212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133212#issuecomment-895024980
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133212` at 64f7698f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- scala-runners

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala-runners/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `jre`.
Near pkgs/development/compilers/scala-runners/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, jre, coursier }:
  |                                 ^
```
--------

Result of `nixpkgs-review pr 133212` at 64f7698f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- scala-runners

  2 suggestions:

- warning: unused-argument

Unused argument: `jre`.
Near pkgs/development/compilers/scala-runners/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, jre, coursier }:
  |                                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala-runners/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
