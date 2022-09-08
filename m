From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.cachix` fails to build
Date: Thu, 08 Sep 2022 19:18:52 +0000
Message-ID: <188401.c1241127782@nixpkgs.nixlore.dev>
In-Reply-To: <188401@nixpkgs.nixlore.dev>
References: <188401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188401#issuecomment-1241127782
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [hercules-ci-cnix-store](https://hackage.haskell.org/package/hercules-ci-cnix-store) seems to link against Nix' libstore, so getting this to work might be more complicated, but it'd be very nice to have a static cachix binary.

Anyone from @NixOS/static have any idea what could be going on here?

The definition of `hercules-ci-cnix-store` in Nixpkgs is:

https://github.com/NixOS/nixpkgs/blob/a013583ca0713ed50be62ca6cb3906c6f03021e7/pkgs/development/haskell-modules/hackage-packages.nix#L135398-L135423

Plus this override:

https://github.com/NixOS/nixpkgs/blob/a013583ca0713ed50be62ca6cb3906c6f03021e7/pkgs/development/haskell-modules/configuration-nix.nix#L862
