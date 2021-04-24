From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Sat, 24 Apr 2021 01:37:08 +0000
Message-ID: <120014.rc619562252@nixpkgs.nixlore.dev>
In-Reply-To: <120014.rc617142646@nixpkgs.nixlore.dev>
References: <120014@nixpkgs.nixlore.dev> <120014.rc617142646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120014#discussion_r619562252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
> @@ -2,15 +2,15 @@
> [...]
> +  version = "1.0.0.70";
>  
>  in stdenv.mkDerivation {
>    pname = "steam-original";
>    inherit version;
>  
>    src = fetchurl {
>      url = "https://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz";

Yes, please. You can throw it into the version update.
