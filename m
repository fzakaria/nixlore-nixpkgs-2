From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.haskell.package-list: init
Date: Thu, 22 Jul 2021 21:18:18 +0000
Message-ID: <131067.rc675169160@nixpkgs.nixlore.dev>
In-Reply-To: <131067.rc674828582@nixpkgs.nixlore.dev>
References: <131067@nixpkgs.nixlore.dev> <131067.rc674828582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131067#discussion_r675169160
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
> @@ -0,0 +1,7 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix curl gnused -I nixpkgs=.
> +
> +package_list="$(nix-build -A haskell.package-list)/nixos-hackage-packages.csv"
> +username=$(grep "^username:" ~/.cabal/config | sed "s/^username: //")
> +password_command=$(grep "^password-command:" ~/.cabal/config | sed "s/^password-command: //")

I have updated the documentation.

Let me know if anything is unclear.
