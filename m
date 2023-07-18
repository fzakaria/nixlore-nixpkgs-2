From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.image-nvim: init at 2023-07-17
Date: Tue, 18 Jul 2023 22:00:00 +0000
Message-ID: <244038.rc1267342321@nixpkgs.nixlore.dev>
In-Reply-To: <244038.patch.8f44c170343a@nixpkgs.nixlore.dev>
References: <244038@nixpkgs.nixlore.dev> <244038.patch.8f44c170343a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244038#discussion_r1267342321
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

please dont add one. luaPackages is already overwritten to `luajitPackages` in the call (but we keep referring to the more generic "luaPackages" since neovim can also run with PUC lua, aka 5.1).
