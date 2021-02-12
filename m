From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clpm: 0.3.5 -> 0.3.6
Date: Fri, 12 Feb 2021 14:01:49 +0000
Message-ID: <112901.c778213109@nixpkgs.nixlore.dev>
In-Reply-To: <112901@nixpkgs.nixlore.dev>
References: <112901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112901#issuecomment-778213109
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112901` at 47335125 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clpm <https://gist.github.com/c7fb79e1b4e2f2e13d2078d061ba41e8>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/clpm/default.nix:25:3:
```
   |
25 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/clpm/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
