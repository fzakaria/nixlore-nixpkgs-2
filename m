From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: fix darwin compilation
Date: Thu, 25 Aug 2022 11:34:52 +0000
Message-ID: <186611.rc954854620@nixpkgs.nixlore.dev>
In-Reply-To: <186611.rc945263473@nixpkgs.nixlore.dev>
References: <186611@nixpkgs.nixlore.dev> <186611.rc945263473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186611#discussion_r954854620
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -1,5 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, autoconf-archive, pkg-config
> -, leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch }:
> +, leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch
> +, darwin

Turns out I made it way harder than it needed to be. No `...`s necessary.
