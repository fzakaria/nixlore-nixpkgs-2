From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.28 -> 2.0.29
Date: Mon, 22 Mar 2021 13:03:06 +0000
Message-ID: <117216.c804043917@nixpkgs.nixlore.dev>
In-Reply-To: <117216@nixpkgs.nixlore.dev>
References: <117216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117216#issuecomment-804043917
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117216` at fe0cd41c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- miniflux

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:210:5:
```
    |
210 |     checkPhase = args.checkPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 117216` at fe0cd41c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- miniflux

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:210:5:
```
    |
210 |     checkPhase = args.checkPhase or ''
    |     ^
```
