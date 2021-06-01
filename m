From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] dconf2nix: 0.0.7 -> 0.0.8
Date: Tue, 01 Jun 2021 00:51:42 +0000
Message-ID: <125142.c851733844@nixpkgs.nixlore.dev>
In-Reply-To: <125142@nixpkgs.nixlore.dev>
References: <125142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125142#issuecomment-851733844
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125142` at a6a62cb3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dconf2nix
- haskellPackages.dconf2nix

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:646:3:
```
    |
646 |   meta = { inherit homepage license platforms; }
    |   ^
```
--------

Result of `nixpkgs-review pr 125142` at a6a62cb3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dconf2nix
- haskellPackages.dconf2nix
