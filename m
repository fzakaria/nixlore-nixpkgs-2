From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross compilation fixes
Date: Tue, 23 Aug 2022 08:27:32 +0000
Message-ID: <187797.rc952310715@nixpkgs.nixlore.dev>
In-Reply-To: <187797.rc950913432@nixpkgs.nixlore.dev>
References: <187797@nixpkgs.nixlore.dev> <187797.rc950913432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187797#discussion_r952310715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -64,7 +64,8 @@ in
>    };
>  
>    luarocks = callPackage ../development/tools/misc/luarocks/default.nix {
> -    inherit lua lib;
> +    inherit lib;
> +    inherit (pkgs.buildPackages) lua;

Ok, I dropped this commit.
