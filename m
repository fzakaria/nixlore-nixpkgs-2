From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bump jitsi-videbridge, jitsi-meet, jicofo
Date: Sat, 13 Feb 2021 01:47:25 +0000
Message-ID: <112957.c778542359@nixpkgs.nixlore.dev>
In-Reply-To: <112957@nixpkgs.nixlore.dev>
References: <112957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112957#issuecomment-778542359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112957` at 1932df34 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- jicofo <https://gist.github.com/fa3826abdcc347cd9187a0d02fecec60>
- jitsi-meet <https://gist.github.com/80a6fb4630e15b8a28aa845c76ac7b87>
- jitsi-videobridge <https://gist.github.com/97ef9d383ff62fa98a803d5c1ceb6485>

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
