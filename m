From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.image-nvim: init at 2023-07-17
Date: Sat, 12 Aug 2023 18:39:49 +0000
Message-ID: <244038.rc1292430573@nixpkgs.nixlore.dev>
In-Reply-To: <244038.rc1267342321@nixpkgs.nixlore.dev>
References: <244038@nixpkgs.nixlore.dev> <244038.rc1267342321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244038#discussion_r1292430573
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -125,6 +125,7 @@
>  
>    # must be lua51Packages
>  , luaPackages
> +, luajitPackages

luaPackages is used only for nvim-teal-maker (I added it it seems). Ideally we should use the neovim interpreter I guess, not sure how to do that properly yet so I will leave it for later.
