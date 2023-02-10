From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 23:11:18 +0000
Message-ID: <211615.rc1103355231@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1103302358@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1103302358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103355231
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,81 @@
> [...]
> +    in with lib; {
> +      description = "Legacy support library for PPD files";
> +      inherit homepage;
> +      changelog = "${homepage}/releases/tag/${version}";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ tmarkus ];
> +      platforms = platforms.unix;
> +    };

I tried this variant previously, but it results in `error: infinite recursion encountered` (not sure why exactly?)
