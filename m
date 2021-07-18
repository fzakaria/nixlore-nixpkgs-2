From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bisq-desktop: Nix package improvements
Date: Sun, 18 Jul 2021 04:07:45 +0000
Message-ID: <130511.c881994032@nixpkgs.nixlore.dev>
In-Reply-To: <130511@nixpkgs.nixlore.dev>
References: <130511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130511#issuecomment-881994032
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130511` at b5d98048 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bisq-desktop

  4 suggestions:

- warning: unused-argument

Unused argument: `psmisc`.
Near pkgs/applications/blockchains/bisq-desktop/default.nix:14:3:
```
   |
14 | , psmisc
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/bisq-desktop/default.nix:65:3:
```
   |
65 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/applications/blockchains/bisq-desktop/default.nix:11:3:
```
   |
11 | , coreutils
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/blockchains/bisq-desktop/default.nix:55:3:
```
   |
55 |   buildPhase = ''
   |   ^
```
