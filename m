From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timg: 1.5.1 -> 1.5.2
Date: Thu, 17 Aug 2023 12:54:36 +0000
Message-ID: <249730.rc1297181822@nixpkgs.nixlore.dev>
In-Reply-To: <249730.rc1297176721@nixpkgs.nixlore.dev>
References: <249730@nixpkgs.nixlore.dev> <249730.rc1297176721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249730#discussion_r1297181822
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/timg/default.nix b/pkgs/tools/graphics/timg/default.nix
> @@ -1,26 +1,28 @@
> [...]
> +, pkg-config
> +, stb
> +, qoi
> +, stdenv
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Yes, it was you pointing me to it in my [last PR](https://github.com/NixOS/nixpkgs/pull/245990) :)
