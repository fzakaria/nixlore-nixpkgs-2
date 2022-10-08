From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Sat, 08 Oct 2022 12:07:25 +0000
Message-ID: <194749.rc990634031@nixpkgs.nixlore.dev>
In-Reply-To: <194749.rc989569900@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.rc989569900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r990634031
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

> Could just format the file which would remove the whitespace

That's definitely cleaner, but I'd still like to know _why_  that is useful for a generated file.
In NixOS/rfcs#0101 it was decided not to format generated files, and there is still no consensus on the style/formatter to use, so why should we add complexity now, at the risk of having to change the formatter later?
