From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.8.1 -> 4.8.3
Date: Wed, 28 Apr 2021 12:50:11 +0000
Message-ID: <121014.c828428446@nixpkgs.nixlore.dev>
In-Reply-To: <121014@nixpkgs.nixlore.dev>
References: <121014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121014#issuecomment-828428446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121014` at 88095fc8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- gmsh
- octavePackages.bim
- octavePackages.msh
- python38Packages.fipy
- python39Packages.fipy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/math/gmsh/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
