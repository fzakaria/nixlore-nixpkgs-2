From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 22:15:57 +0000
Message-ID: <211615.rc1083095368@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082842164@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082842164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083095368
X-GitHub-Login: hesiod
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

I took the `withAvahi` logic from `cups-filters`, where it was added in 9a93279738708df0801185a35fb31671b4616b70 (PR  #148257), so I'm assuming there's a purpose to it
