From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Tue, 25 May 2021 16:47:27 +0000
Message-ID: <124398.c848042509@nixpkgs.nixlore.dev>
In-Reply-To: <124398@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#issuecomment-848042509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124398` at 4ea29081 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dconf2nix
- haskellPackages.dconf2nix

--------

Result of `nixpkgs-review pr 124398` at 4ea29081 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
