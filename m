From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplusToolbox: 1.7.0 -> 1.7.1
Date: Wed, 10 Mar 2021 03:11:06 +0000
Message-ID: <115663.c794794840@nixpkgs.nixlore.dev>
In-Reply-To: <115663@nixpkgs.nixlore.dev>
References: <115663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115663#issuecomment-794794840
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115663` at 1755fa78 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tlaplusToolbox <https://gist.github.com/7378e0ed22d5e78bcab1648792506809>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/logic/tlaplus/toolbox.nix:79:5:
```
   |
79 |     maintainers = [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/tlaplus/toolbox.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
