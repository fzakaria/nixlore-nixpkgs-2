From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.image-nvim: init at 2023-07-17
Date: Tue, 18 Jul 2023 22:43:04 +0000
Message-ID: <244038.rc1267365136@nixpkgs.nixlore.dev>
In-Reply-To: <244038.rc1267342321@nixpkgs.nixlore.dev>
References: <244038@nixpkgs.nixlore.dev> <244038.rc1267342321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244038#discussion_r1267365136
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -125,6 +125,7 @@
>  
>    # must be lua51Packages
>  , luaPackages
> +, luajitPackages

I had to add this line since `luaPackages` would cause `nix build .#vimPlugins.image-nvim` to error with `Package ‘lua5.1-magick-1.6.0-1’ in /nix/store/9hxz2pwnyvmjmj5hw92wnvb2hnvnic4z-source/pkgs/development/lua-modules/generated-packages.nix:2422 is marked as broken, refusing to evaluate.` Don't know if there's another way to fix this
