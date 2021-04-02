From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: 1.7.0 -> 1.7.1
Date: Fri, 02 Apr 2021 22:19:41 +0000
Message-ID: <118361.c812738356@nixpkgs.nixlore.dev>
In-Reply-To: <118361@nixpkgs.nixlore.dev>
References: <118361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118361#issuecomment-812738356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118361` at c283daf3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterdiscordctl

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/betterdiscordctl/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/betterdiscordctl/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch }:
  |                                 ^
```
--------

Result of `nixpkgs-review pr 118361` at c283daf3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterdiscordctl

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/betterdiscordctl/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch }:
  |                                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/betterdiscordctl/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
