From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: fix darwin compilation
Date: Sun, 21 Aug 2022 01:49:05 +0000
Message-ID: <186611.rc950773311@nixpkgs.nixlore.dev>
In-Reply-To: <186611.rc945263473@nixpkgs.nixlore.dev>
References: <186611@nixpkgs.nixlore.dev> <186611.rc945263473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186611#discussion_r950773311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -1,5 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, autoconf-archive, pkg-config
> -, leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch }:
> +, leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch
> +, darwin

> it's a solution that doesn't require complicated rewrite



> using `...` to ignore them

Adding two ... is not complicated.
