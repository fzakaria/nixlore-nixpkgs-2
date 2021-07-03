From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: 0.9.1 -> 0.9.2
Date: Sat, 03 Jul 2021 18:12:07 +0000
Message-ID: <129147.c873447794@nixpkgs.nixlore.dev>
In-Reply-To: <129147@nixpkgs.nixlore.dev>
References: <129147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129147#issuecomment-873447794
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129147` at f269eaff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 129147` at f269eaff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
