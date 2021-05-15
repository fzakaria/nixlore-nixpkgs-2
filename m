From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foma: fix darwin build
Date: Sat, 15 May 2021 13:20:46 +0000
Message-ID: <123100.c841658347@nixpkgs.nixlore.dev>
In-Reply-To: <123100@nixpkgs.nixlore.dev>
References: <123100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123100#issuecomment-841658347
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123100` at 3de0119f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- foma
- haskellPackages.foma

--------

Result of `nixpkgs-review pr 123100` at 3de0119f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- foma
- haskellPackages.foma

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/misc/foma/default.nix:24:3:
```
   |
24 |   patchPhase = ''
   |   ^
```
