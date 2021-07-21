From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fzf-checkout-vim: init at 2021-07-21
Date: Wed, 21 Jul 2021 23:17:59 +0000
Message-ID: <130973.rc674405604@nixpkgs.nixlore.dev>
In-Reply-To: <130973.patch.782f6b73be7b@nixpkgs.nixlore.dev>
References: <130973@nixpkgs.nixlore.dev> <130973.patch.782f6b73be7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130973#discussion_r674405604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -1713,6 +1713,26 @@ final: prev:
> [...]
> +    # This prevents it.
> +    prePatch = ''
> +      rm Makefile
> +    '';
> +
> +    meta.homepage = "https://github.com/stsewd/fzf-checkout.vim";
> +  };
> +

That does not work and will be overwritten when regenerated. Please move the extra things to https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/overrides.nix and generate the file.
