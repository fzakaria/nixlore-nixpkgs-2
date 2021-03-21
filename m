From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpg_query: init at 13-2.0.4
Date: Sun, 21 Mar 2021 01:05:31 +0000
Message-ID: <117080.c803493909@nixpkgs.nixlore.dev>
In-Reply-To: <117080@nixpkgs.nixlore.dev>
References: <117080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117080#issuecomment-803493909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117080` at c93f08a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libpg_query <https://gist.github.com/d94e2e62133750fa6f3e445a13d11ea0>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libpg_query/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117080` at c93f08a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- libpg_query <https://gist.github.com/cb5d90e55ecc7cbecc7dc5d7e143ee68>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libpg_query/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
