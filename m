From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 11:40:33 +0000
Message-ID: <121839.rc627341797@nixpkgs.nixlore.dev>
In-Reply-To: <121839.patch.7f236bd4b245@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.patch.7f236bd4b245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627341797
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/update-hackage.sh b/maintainers/scripts/haskell/update-hackage.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p nix curl jq nix-prefetch-github -I nixpkgs=.
> +#! nix-shell -i bash -p nix curl jq nix-prefetch-github git gnused -I nixpkgs=.

This change seems to be left over.
