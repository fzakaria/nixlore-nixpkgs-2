From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: 21.1.0 -> 21.2.0
Date: Wed, 10 Feb 2021 14:55:38 +0000
Message-ID: <112655.c776763302@nixpkgs.nixlore.dev>
In-Reply-To: <112655@nixpkgs.nixlore.dev>
References: <112655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112655#issuecomment-776763302
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112655` at be145107 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- marvin <https://gist.github.com/d4f77e4853bf03bd6abff053aab47dd3>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/chemistry/marvin/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
