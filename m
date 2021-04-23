From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Fri, 23 Apr 2021 21:17:04 +0000
Message-ID: <120014.rc619500233@nixpkgs.nixlore.dev>
In-Reply-To: <120014.rc617142646@nixpkgs.nixlore.dev>
References: <120014@nixpkgs.nixlore.dev> <120014.rc617142646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120014#discussion_r619500233
X-GitHub-Login: berbiche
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

@SuperSandro2000 @delroth 
Can the change to the URL also be done in the current PR?
If so, it would need two commits (imo): one for the version change and the other for the URL change.
