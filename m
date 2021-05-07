From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: 2020-11-10 -> 2021-04-25
Date: Fri, 07 May 2021 14:25:17 +0000
Message-ID: <122022.c834451370@nixpkgs.nixlore.dev>
In-Reply-To: <122022@nixpkgs.nixlore.dev>
References: <122022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122022#issuecomment-834451370
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122022` at bdd21fa1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rss-bridge

  4 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/web-apps/rss-bridge/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/servers/web-apps/rss-bridge/default.nix:1:16:
```
  |
1 | { config, lib, pkgs, fetchFromGitHub, stdenv, ... }:
  |                ^
```
- warning: unused-argument

Unused argument: `config`.
Near pkgs/servers/web-apps/rss-bridge/default.nix:1:3:
```
  |
1 | { config, lib, pkgs, fetchFromGitHub, stdenv, ... }:
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/rss-bridge/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122022` at b601a32d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rss-bridge
- rss-bridge-cli

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/rss-bridge/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
