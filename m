From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.148.0 -> 0.149.0
Date: Thu, 22 Apr 2021 10:15:07 +0000
Message-ID: <120184.c824716962@nixpkgs.nixlore.dev>
In-Reply-To: <120184@nixpkgs.nixlore.dev>
References: <120184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120184#issuecomment-824716962
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120184` at e4bd03b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flow

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/analysis/flow/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 120184` at e4bd03b9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flow
