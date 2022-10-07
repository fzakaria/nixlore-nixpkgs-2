From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Fri, 07 Oct 2022 13:58:19 +0000
Message-ID: <194749.rc990122369@nixpkgs.nixlore.dev>
In-Reply-To: <194749.rc989569900@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.rc989569900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r990122369
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -92,3 +92,6 @@ trim_trailing_whitespace = unset
>  
>  [pkgs/tools/misc/timidity/timidity.cfg]
>  trim_trailing_whitespace = unset
> +
> +[pkgs/games/minetest/packages/contentdb/default.nix]

The others (only `eggs.nix` files and `hackage-packages.nix`) were pre-existing when we added this check and they won't be exemption when we start formatting `.nix` files. 

> make the generator script less readable.

Could just format the file which would remove the whitespace.
