From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bump jitsi-videbridge, jitsi-meet, jicofo
Date: Sat, 13 Feb 2021 01:47:53 +0000
Message-ID: <112957.c778542421@nixpkgs.nixlore.dev>
In-Reply-To: <112957@nixpkgs.nixlore.dev>
References: <112957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112957#issuecomment-778542421
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112957` at 1932df34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- jicofo <https://gist.github.com/6e3328161a88680830a5a4ade481d6ad>
- jitsi-meet <https://gist.github.com/6150d89e9a33e7f97b041d7d9fc997e1>
- jitsi-videobridge <https://gist.github.com/8d286b540612d678bcfa28b8fadb5d10>

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/jicofo/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/jitsi-videobridge/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/jitsi-meet/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/servers/jicofo/default.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, dpkg, jre_headless, nixosTests }:
  |   ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/servers/web-apps/jitsi-meet/default.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, nixosTests }:
  |   ^
```
