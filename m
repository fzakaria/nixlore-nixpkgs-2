From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetgen: 1.5.1 -> 1.6.0
Date: Wed, 10 Mar 2021 00:54:59 +0000
Message-ID: <115657.c794676832@nixpkgs.nixlore.dev>
In-Reply-To: <115657@nixpkgs.nixlore.dev>
References: <115657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115657#issuecomment-794676832
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115657` at 855e3cc5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tetgen <https://gist.github.com/f06df4a90137760abeac7793ba9bbe9e>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/geometry/tetgen/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/geometry/tetgen/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
