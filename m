From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Sat, 18 Mar 2023 02:03:06 +0000
Message-ID: <221699.c1474589635@nixpkgs.nixlore.dev>
In-Reply-To: <221699@nixpkgs.nixlore.dev>
References: <221699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221699#issuecomment-1474589635
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221699` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sqlcmd

I have a hash mismatch when trying to build this
```
sqlcmd-0.15.3-go-modules> installing
error: hash mismatch in fixed-output derivation '/nix/store/m8bpv64h5zvgl6w81pvw408k6h8nl48p-sqlcmd-0.15.3-go-modules.drv':
         specified: sha256-/51qs7ACE9UmyE59Tsto+Xm240H6IUL8eNKfLgb5LUE=
            got:    sha256-PuPP6BBentq99dUiJl6B4eD9avHzmbQOffP0vPdpdLo=
error: 1 dependencies of derivation '/nix/store/x3psfrvx909pnvpmyflxz9kgbqmx8m55-sqlcmd-0.15.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rzrjxqchmpnrs90ra7qrp2m5cwias9if-review-shell.drv' failed to build
```
