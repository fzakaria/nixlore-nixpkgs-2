From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astromenace: 1.3.2 -> 1.4.1
Date: Sun, 12 Dec 2021 11:48:26 +0000
Message-ID: <150258.rc767262941@nixpkgs.nixlore.dev>
In-Reply-To: <150258.patch.7810e5eb0ce0@nixpkgs.nixlore.dev>
References: <150258@nixpkgs.nixlore.dev> <150258.patch.7810e5eb0ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150258#discussion_r767262941
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/astromenace/default.nix b/pkgs/games/astromenace/default.nix
> @@ -12,27 +12,29 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  meta = {
> +  meta = with lib; {
>      description = "Hardcore 3D space shooter with spaceship upgrade possibilities";
>      homepage = "https://www.viewizard.com/";
> -    license = lib.licenses.gpl3;
> -    platforms = lib.platforms.linux;
> +    license = licenses.gpl3;

`gpl3` is deprecated. `gpl3Only` or `gpl3Plus`?
