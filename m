From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.31 -> 2.0.32
Date: Tue, 17 Aug 2021 22:38:24 +0000
Message-ID: <134417.c900677225@nixpkgs.nixlore.dev>
In-Reply-To: <134417@nixpkgs.nixlore.dev>
References: <134417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134417#issuecomment-900677225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134417` at 5f8c724f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- miniflux

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:233:5:
```
    |
233 |     checkPhase = args.checkPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 134417` at 5f8c724f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- miniflux

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:233:5:
```
    |
233 |     checkPhase = args.checkPhase or ''
    |     ^
```
