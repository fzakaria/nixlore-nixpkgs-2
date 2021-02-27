From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gollum: 5.1.2 -> 5.2.1 and maintainership transfer
Date: Sat, 27 Feb 2021 19:24:26 +0000
Message-ID: <114584.c787122643@nixpkgs.nixlore.dev>
In-Reply-To: <114584@nixpkgs.nixlore.dev>
References: <114584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114584#issuecomment-787122643
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114584` at 59f78c64 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gollum <https://gist.github.com/cb79533404c123426e3096962cdcca71>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/gollum/default.nix:13:3:
```
   |
13 |   installPhase = let
   |   ^
```
--------

Result of `nixpkgs-review pr 114584` at 59f78c64 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gollum <https://gist.github.com/62b207c1c0eadc598039cb9575cabfdf>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/gollum/default.nix:13:3:
```
   |
13 |   installPhase = let
   |   ^
```
