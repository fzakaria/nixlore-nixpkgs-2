From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swfmill: add -lz to LDFLAGS explicitly
Date: Sat, 13 May 2023 17:19:07 +0000
Message-ID: <231682.rc1193015829@nixpkgs.nixlore.dev>
In-Reply-To: <231682.rc1193012946@nixpkgs.nixlore.dev>
References: <231682@nixpkgs.nixlore.dev> <231682.rc1193012946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231682#discussion_r1193015829
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/swfmill/default.nix b/pkgs/tools/video/swfmill/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>  
>    # Fixes build with GCC 6
>    env.NIX_CFLAGS_COMPILE = "-std=c++03";
> +  env.NIX_LDFLAGS = "-lz";

Fixed.
