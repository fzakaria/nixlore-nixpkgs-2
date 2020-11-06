From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: 1.17.0 -> 1.18.0, pymupdf: 1.17.6 -> 1.18.0, llpp 32 -> 33
Date: Fri, 06 Nov 2020 12:38:42 +0000
Message-ID: <100441.rc518725167@nixpkgs.nixlore.dev>
In-Reply-To: <100441.patch.70e16bce7ab5@nixpkgs.nixlore.dev>
References: <100441@nixpkgs.nixlore.dev> <100441.patch.70e16bce7ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100441#discussion_r518725167
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -2,7 +2,7 @@
>  , cmake, pkgconfig, zlib, libpng, makeWrapper
>  , enableGSL ? true, gsl
>  , enableGhostScript ? true, ghostscript
> -, enableMuPDF ? true, mupdf-1-17
> +, enableMuPDF ? true, mupdf_1_17

Can you squash that fixup into cf9e181cbdf7bd9c015d7c32eb936a9ed315e3f4 ?
