From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmp: 4.1.0 -> 4.2.0
Date: Sat, 17 Jun 2023 06:03:54 +0000
Message-ID: <238164.rc1232972019@nixpkgs.nixlore.dev>
In-Reply-To: <238164.rc1232943917@nixpkgs.nixlore.dev>
References: <238164@nixpkgs.nixlore.dev> <238164.rc1232943917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238164#discussion_r1232972019
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/xmp/default.nix b/pkgs/applications/audio/xmp/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "xmp";
> -  version = "4.1.0";
> +  version = "4.2.0";
>  
>    src = fetchurl {

How about using [autoreconfHook](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autoconf)?
If not, leave a comment to avoid future confusion.
