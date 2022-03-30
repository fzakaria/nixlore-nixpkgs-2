From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Wed, 30 Mar 2022 21:42:22 +0000
Message-ID: <166451.rc838991709@nixpkgs.nixlore.dev>
In-Reply-To: <166451.patch.8cd9c041b405@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev> <166451.patch.8cd9c041b405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#discussion_r838991709
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -23,23 +23,17 @@ assert splitStaticOutput -> static;
> [...]
>  
>    src = fetchurl {
>      urls =
>        [ "https://www.zlib.net/fossils/zlib-${version}.tar.gz"  # stable archive path
>          "mirror://sourceforge/libpng/zlib/${version}/zlib-${version}.tar.gz"
>        ];
> -    sha256 = "c3e5e9fdd5004dcb542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1";
> +    sha256 = "1n9na4fq4wagw1nzsfjr6wyly960jfa94460ncbf6p1fac44i14i";

Maybe it's a better idea to use the hex representation? This is the right hash, but the hex representation of a hash for a package that rarely changes is easier to verify at a glance against the zlib website (which is where I got that hash)
