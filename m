From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 27 Aug 2023 16:21:34 +0000
Message-ID: <203433.rc1306690246@nixpkgs.nixlore.dev>
In-Reply-To: <203433.rc1306573752@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.rc1306573752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1306690246
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --replace "chemical/x-ncbi-asn1-binary			val aso;" \
> +                "chemical/x-ncbi-asn1-binary			val;"\
> +      --replace "image/j2c					j2c J2C j2k J2K;" \
> +                "image/j2c					j2c j2k;" \
> +      --replace "image/vnd.globalgraphics.pgb			PGB pgb;" \
> +                "image/vnd.globalgraphics.pgb			pgb;" \
> +      --replace "text/x-tcl					tcl tk;" \
> +                "text/x-tcl					tk;"

Added pre-replacement of TAB symbols.
