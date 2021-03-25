From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.8.0 -> 4.8.1
Date: Thu, 25 Mar 2021 09:11:05 +0000
Message-ID: <117564.c806487256@nixpkgs.nixlore.dev>
In-Reply-To: <117564@nixpkgs.nixlore.dev>
References: <117564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117564#issuecomment-806487256
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117564` at 29d272cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
