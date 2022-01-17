From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 17 Jan 2022 19:16:56 +0000
Message-ID: <155395.rc786248944@nixpkgs.nixlore.dev>
In-Reply-To: <155395.rc786211549@nixpkgs.nixlore.dev>
References: <155395@nixpkgs.nixlore.dev> <155395.rc786211549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155395#discussion_r786248944
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/planetaryannihilation/default.nix b/pkgs/games/planetaryannihilation/default.nix
> @@ -16,7 +16,8 @@ assert ((config.planetary_annihilation or null).sha256 or null) != null;
>  */
>  
>  stdenv.mkDerivation {
> -  name = "planetary-annihalation";
> +  pname = "planetary-annihalation";
> +  version = "62857";
>  
>    src = fetchurl {

should be fixed
