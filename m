From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft_gsl: 2.1.0 -> 3.1.0
Date: Sun, 18 Jul 2021 09:17:07 +0000
Message-ID: <130527.c882026770@nixpkgs.nixlore.dev>
In-Reply-To: <130527@nixpkgs.nixlore.dev>
References: <130527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130527#issuecomment-882026770
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130527` at fe195f61 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- microsoft_gsl

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/microsoft_gsl/default.nix:35:3:
```
   |
35 |   checkPhase = "make test";
   |   ^
```
