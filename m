From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Wed, 21 Apr 2021 01:38:58 +0000
Message-ID: <120014.rc617142646@nixpkgs.nixlore.dev>
In-Reply-To: <120014.patch.46bd459341fe@nixpkgs.nixlore.dev>
References: <120014@nixpkgs.nixlore.dev> <120014.patch.46bd459341fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120014#discussion_r617142646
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

We could use urls and upload it to web.archive.org :P
