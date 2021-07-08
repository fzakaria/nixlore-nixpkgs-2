From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: 0.9.2 -> 0.9.3
Date: Thu, 08 Jul 2021 06:48:45 +0000
Message-ID: <129607.c876177678@nixpkgs.nixlore.dev>
In-Reply-To: <129607@nixpkgs.nixlore.dev>
References: <129607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129607#issuecomment-876177678
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129607` at 375a23f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- infracost

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:213:5:
```
    |
213 |     checkPhase = args.checkPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 129607` at 375a23f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- infracost

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:213:5:
```
    |
213 |     checkPhase = args.checkPhase or ''
    |     ^
```
