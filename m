From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 20 Oct 2022 10:15:57 +0000
Message-ID: <194749.rc1000437251@nixpkgs.nixlore.dev>
In-Reply-To: <194749.rc989569900@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.rc989569900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r1000437251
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

> What benefit is there in excluding files? Isn't it easier if the entire tree is consistent?

I think it isn't really easier for anyone, since nobody is going to manually touch that file.

But...

> If haskell is fixed do you still think this file should to be excluded?

Probably not

> Where does it day that?

Looks like I can't find it anymore... I only find conflicting info about that now

> Doesn't seem complicated.

Fair enough, and this is really a minor thing so I don't know why I was so stubborn...

Fixed. Now the extra whitespaces are filtered out.
