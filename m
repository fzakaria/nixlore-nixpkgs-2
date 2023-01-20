From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 17:08:11 +0000
Message-ID: <211615.rc1082842164@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1082842164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,102 @@
> [...]
> +, libpng
> +, libtiff
> +, pkg-config
> +, poppler_utils
> +, mupdf # mutool
> +, poppler
> +, qpdf
> +, withAvahi ? true

What would be the usecase for this option? If there is not really one we might as well remove it.
