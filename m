From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-nix-shell: 0.1.0 -> 0.4.0
Date: Mon, 23 Aug 2021 09:17:32 +0000
Message-ID: <135420.c903590179@nixpkgs.nixlore.dev>
In-Reply-To: <135420@nixpkgs.nixlore.dev>
References: <135420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135420#issuecomment-903590179
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135420` at 2d043248 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zsh-nix-shell

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-nix-shell/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/shells/zsh/zsh-nix-shell/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, pkgs }:
  |                                 ^
```
--------

Result of `nixpkgs-review pr 135420` at 2d043248 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zsh-nix-shell

  2 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/shells/zsh/zsh-nix-shell/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, pkgs }:
  |                                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-nix-shell/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
