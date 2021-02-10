From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Small updates
Date: Wed, 10 Feb 2021 15:37:08 +0000
Message-ID: <112662.rc573833045@nixpkgs.nixlore.dev>
In-Reply-To: <112662.patch.c2e7f9ad61f6@nixpkgs.nixlore.dev>
References: <112662@nixpkgs.nixlore.dev> <112662.patch.c2e7f9ad61f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112662#discussion_r573833045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17916,7 +17916,8 @@ in
>    inherit (callPackages ../servers/mpd { })
>      mpd mpd-small mpdWithFeatures;
>  
> -  mpd_clientlib = callPackage ../servers/mpd/clientlib.nix { };
> +  mpd_clientlib = libmpdclient;

Maybe we want to move this to alias.nix.
