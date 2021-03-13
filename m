From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oppai-ng: 4.0.0 -> 4.1.0
Date: Sat, 13 Mar 2021 10:39:22 +0000
Message-ID: <116165.c798129086@nixpkgs.nixlore.dev>
In-Reply-To: <116165@nixpkgs.nixlore.dev>
References: <116165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116165#issuecomment-798129086
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116165` at ee804544 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- oppai-ng <https://gist.github.com/d6fda3c3365b924abb299047fa1d5aa7>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/misc/oppai-ng/default.nix:16:3:
```
   |
16 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/oppai-ng/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
