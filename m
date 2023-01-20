From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 23:48:19 +0000
Message-ID: <211615.rc1083143360@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082836105@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082836105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083143360
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,71 @@
> [...]
> +, fetchFromGitHub
> +, autoreconfHook
> +, cups
> +, libcupsfilters
> +, ghostscript
> +, pkg-config
> +, poppler_utils
> +, mupdf # mutool

resolved (mutool is now specified explicitly, so the use of mupdf should be clear now)
