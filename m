From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Sun, 26 Mar 2023 21:52:48 +0000
Message-ID: <223303.rc1148654404@nixpkgs.nixlore.dev>
In-Reply-To: <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev> <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#discussion_r1148654404
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -6,6 +6,7 @@
>  , libpaper, graphite2, zziplib, harfbuzz, potrace, gmp, mpfr
>  , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash
>  , makeWrapper, shortenPerlShebang
> +, withCrossBootstrapTools ? false

I suggest moving `himktables` to a separate output, rather than creating two copies of `bin.core`. The rest looks promising but I don't understand cross compilation!
