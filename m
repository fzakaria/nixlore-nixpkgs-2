From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 28 Jul 2022 06:59:07 +0000
Message-ID: <183099.rc931849044@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc931612125@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc931612125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r931849044
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pc-ble-driver/default.nix b/pkgs/development/libraries/pc-ble-driver/default.nix
> @@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1609x17sbfi668jfwyvnfk9z29w6cgzvgv67xcpvpx5jv0czpcdj";
>    };
>  
> +  patches = [
> +     # Fix build with GCC 11
> +    (fetchpatch {
> +      url = "https://github.com/NordicSemiconductor/pc-ble-driver/commit/37258e65bdbcd0b4369ae448faf650dd181816ec.patch";

This is directly taken from https://github.com/NixOS/nixpkgs/pull/180075, so you would need to review this there.
