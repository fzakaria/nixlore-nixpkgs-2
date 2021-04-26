From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgt: init at 2021-04-07
Date: Mon, 26 Apr 2021 22:42:59 +0000
Message-ID: <120795.c827188528@nixpkgs.nixlore.dev>
In-Reply-To: <120795@nixpkgs.nixlore.dev>
References: <120795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120795#issuecomment-827188528
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120795` at 99742174 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kgt

  3 suggestions:

- warning: unused-argument

Unused argument: `libxslt`.
Near pkgs/development/tools/kgt/default.nix:1:40:
```
  |
1 | { lib, stdenv, fetchFromGitHub, bmake, libxslt, mandoc, cleanPackaging }:
  |                                        ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/kgt/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `mandoc`.
Near pkgs/development/tools/kgt/default.nix:1:49:
```
  |
1 | { lib, stdenv, fetchFromGitHub, bmake, libxslt, mandoc, cleanPackaging }:
  |                                                 ^
```
--------

Result of `nixpkgs-review pr 120795` at 99742174 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kgt

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/kgt/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `libxslt`.
Near pkgs/development/tools/kgt/default.nix:1:40:
```
  |
1 | { lib, stdenv, fetchFromGitHub, bmake, libxslt, mandoc, cleanPackaging }:
  |                                        ^
```
- warning: unused-argument

Unused argument: `mandoc`.
Near pkgs/development/tools/kgt/default.nix:1:49:
```
  |
1 | { lib, stdenv, fetchFromGitHub, bmake, libxslt, mandoc, cleanPackaging }:
  |                                                 ^
```
