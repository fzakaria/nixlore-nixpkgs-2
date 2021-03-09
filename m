From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphene-hardened-malloc: 2 -> 6
Date: Tue, 09 Mar 2021 16:19:30 +0000
Message-ID: <115546.c794111812@nixpkgs.nixlore.dev>
In-Reply-To: <115546@nixpkgs.nixlore.dev>
References: <115546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115546#issuecomment-794111812
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115546` at 94cd7837 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- graphene-hardened-malloc <https://gist.github.com/e614d1629f491a93e53cba9b7d1d5837>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115546` at 94cd7837 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- graphene-hardened-malloc <https://gist.github.com/dc04609ba60e4e98cbf45e5b5590f352>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/graphene-hardened-malloc/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
