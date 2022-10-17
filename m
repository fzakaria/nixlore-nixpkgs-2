From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Mon, 17 Oct 2022 11:09:28 +0000
Message-ID: <194749.rc996927302@nixpkgs.nixlore.dev>
In-Reply-To: <194749.rc989569900@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.rc989569900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r996927302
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

> I'd still like to know why that is useful for a generated file.

What benefit is there in excluding files? Isn't it easier if the entire tree is consistent? Currently there are only 5 nix files excluded because of whitespace, I can easily reduce that to just one (haskell package set). If haskell is fixed do you still think this file should to be excluded?

> it was decided not to format generated files

Where does it day that?

> so why should we add complexity now

Doesn't seem complicated.

> at the risk of having to change the formatter later

What does it matter if it needs to be changed?
