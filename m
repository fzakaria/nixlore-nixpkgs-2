From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: remove alias to incompatible package
Date: Sun, 10 Jan 2021 00:01:42 +0000
Message-ID: <108897.rc554488291@nixpkgs.nixlore.dev>
In-Reply-To: <108897.patch.052f58ffae31@nixpkgs.nixlore.dev>
References: <108897@nixpkgs.nixlore.dev> <108897.patch.052f58ffae31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108897#discussion_r554488291
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -158,7 +158,7 @@ mapAliases ({
>    firefoxWrapper = firefox;           # 2015-09
>  
>    firestr = throw "firestr has been removed."; # added 2019-12-08
> -  fish-foreign-env = fishPlugins.foreign-env; # added 2020-12-29
> +  fish-foreign-env = throw "fish-foreign-env has been replaced with fishPlugins.foreign-env"; # added 2020-12-29

I'm unfamiliar with the `aliases.nix` conventions -- should the date here be updated (since the alias contents have changed)?
