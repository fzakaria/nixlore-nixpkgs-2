From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.13.1
Date: Fri, 15 Oct 2021 02:25:33 +0000
Message-ID: <141694.c943933573@nixpkgs.nixlore.dev>
In-Reply-To: <141694@nixpkgs.nixlore.dev>
References: <141694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141694#issuecomment-943933573
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141694` at 50ec7a37 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zephyr-sdk

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/embedded/zephyr-sdk/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 141694` at 50ec7a37 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zephyr-sdk

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/embedded/zephyr-sdk/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
