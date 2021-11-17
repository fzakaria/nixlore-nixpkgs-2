From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Many improvements to haskell.packages.ghcHEAD
Date: Wed, 17 Nov 2021 13:29:58 +0000
Message-ID: <146381.rc751241157@nixpkgs.nixlore.dev>
In-Reply-To: <146381.rc751223692@nixpkgs.nixlore.dev>
References: <146381@nixpkgs.nixlore.dev> <146381.rc751223692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146381#discussion_r751241157
X-GitHub-Login: expipiplus1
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

yeah, I've actually already asked on the ghc channel as there wasn't one in the repo. Won't merge without adding it
