From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] montserrat: 1.0 -> 7.210
Date: Tue, 09 Feb 2021 15:23:40 +0000
Message-ID: <112527.c776020019@nixpkgs.nixlore.dev>
In-Reply-To: <112527@nixpkgs.nixlore.dev>
References: <112527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112527#issuecomment-776020019
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112527` at 3aae1a7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- montserrat <https://gist.github.com/f3fdd731c51596d51a326b7cac273ea5>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/montserrat/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
