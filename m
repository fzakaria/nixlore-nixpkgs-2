From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Many improvements to haskell.packages.ghcHEAD
Date: Wed, 17 Nov 2021 13:08:51 +0000
Message-ID: <146381.rc751223692@nixpkgs.nixlore.dev>
In-Reply-To: <146381.patch.1d9b3c3002fc@nixpkgs.nixlore.dev>
References: <146381@nixpkgs.nixlore.dev> <146381.patch.1d9b3c3002fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146381#discussion_r751223692
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/update-head.hackage.hs b/maintainers/scripts/haskell/update-head.hackage.hs
> @@ -0,0 +1,211 @@
> [...]
> +#! nix-shell -p nixfmt
> +#! nix-shell -i runhaskell
> +
> +
> +{-
> +
> +This is largely copied from the generate-nix-overrides.hs script in the
> +head.hackage repo.

What license is that? Having an [SPDX Id](https://spdx.dev/ids/) in the comment here would be good if necessary
