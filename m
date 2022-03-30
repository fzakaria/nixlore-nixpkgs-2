From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Wed, 30 Mar 2022 21:21:13 +0000
Message-ID: <166451.rc838974728@nixpkgs.nixlore.dev>
In-Reply-To: <166451.patch.8cd9c041b405@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev> <166451.patch.8cd9c041b405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#discussion_r838974728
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
> +    sha256 = "c3e5e9fdd522222b542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1";

What is the SHA256  `c3e5e9fdd522222b542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1`? It looks like the old SHA256 `c3e5e9fdd5004dcb542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1` with a few bits corrupted.

The actual SHA256 of zlib should be  `91844808532e5ce316b3c010929493c0244f3d37593afd6de04f71821d5136d9`.
