From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Drop Google Play Music-related packages
Date: Sun, 07 Mar 2021 13:52:26 +0000
Message-ID: <115239.rc589033641@nixpkgs.nixlore.dev>
In-Reply-To: <115239.patch.b961b571bb9c@nixpkgs.nixlore.dev>
References: <115239@nixpkgs.nixlore.dev> <115239.patch.b961b571bb9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115239#discussion_r589033641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2766,12 +2764,6 @@ in {
>  
>    googlemaps = callPackage ../development/python-modules/googlemaps { };
>  
> -  google-music = callPackage ../development/python-modules/google-music { };
> -
> -  google-music-proto = callPackage ../development/python-modules/google-music-proto { };
> -
> -  google-music-utils = callPackage ../development/python-modules/google-music-utils { };

some entries in aliases.nix would be nice to have.
