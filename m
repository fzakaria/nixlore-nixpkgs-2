From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Sun, 21 Mar 2021 13:59:48 +0000
Message-ID: <117116.c803585466@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-803585466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117116` at 3be90191 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- dart <https://gist.github.com/55408d9d9bda4a07bc6d9a10870a7b82>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/dart/default.nix:49:3:
```
   |
49 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117116` at 3be90191 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dart <https://gist.github.com/33bd99840fe79fe7872c24ae40cdc05a>
- flutter (flutterPackages.stable)
- hover

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/dart/default.nix:49:3:
```
   |
49 |   installPhase = ''
   |   ^
```
