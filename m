From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commonsCompress: 1.20 -> 1.21
Date: Sun, 25 Jul 2021 14:45:12 +0000
Message-ID: <131476.c886212238@nixpkgs.nixlore.dev>
In-Reply-To: <131476@nixpkgs.nixlore.dev>
References: <131476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131476#issuecomment-886212238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131476` at 6b2f8539 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- commonsCompress

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/java/commons/compress/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 131476` at 6b2f8539 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- commonsCompress

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/java/commons/compress/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
