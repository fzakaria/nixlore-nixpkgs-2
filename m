From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Fri, 07 Oct 2022 13:45:30 +0000
Message-ID: <194749.rc990108947@nixpkgs.nixlore.dev>
In-Reply-To: <194749.rc989569900@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.rc989569900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r990108947
X-GitHub-Login: fgaz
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

Why? Other generated files get the exception, the trailing whitespace does no harm since the file is always regenerated in the same way, and removing it would make the generator script less readable.
