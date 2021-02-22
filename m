From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt-extras: Convert VM test into installCheckPhase
Date: Mon, 22 Feb 2021 01:21:08 +0000
Message-ID: <113961.c782977735@nixpkgs.nixlore.dev>
In-Reply-To: <113961@nixpkgs.nixlore.dev>
References: <113961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113961#issuecomment-782977735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113961` at 4b790f92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbt-extras <https://gist.github.com/a4ba97bc5fa0fd2ef1d98f87415474dd>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt-extras/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113961` at 4b790f92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sbt-extras <https://gist.github.com/6d0ec725cd51191b99b5d7424ed04874>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt-extras/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
