From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Thu, 24 Aug 2023 16:33:11 +0000
Message-ID: <245704.rc1304596249@nixpkgs.nixlore.dev>
In-Reply-To: <245704.patch.5199d089980b@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev> <245704.patch.5199d089980b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#discussion_r1304596249
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1722,9 +1722,7 @@ with pkgs;
>      libgamemode32 = pkgsi686Linux.gamemode.lib;
>    };
>  
> -  gamescope = callPackage ../applications/window-managers/gamescope {
> -    wlroots = wlroots_0_16;
> -  };
> +  gamescope = callPackage ../applications/window-managers/gamescope { };

That way we don't depend on a fixed wlroots version anymore.
