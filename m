From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 20 Oct 2022 11:45:18 +0000
Message-ID: <194749.rc1000519006@nixpkgs.nixlore.dev>
In-Reply-To: <194749.patch.ec036a7f6286@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.patch.ec036a7f6286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r1000519006
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -48,5 +48,15 @@
>  
>      # This is an alias which we disallow by default; explicitly allow it
>      emacs28Packages = emacs28.pkgs;
> +
> +    # FIXME: if minetestPackages uses callPackage anywhere, this will not work. Why?

I have no clue why this doesn't work with `callPackage`, I could use some help here
