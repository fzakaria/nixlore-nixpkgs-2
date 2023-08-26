From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sat, 26 Aug 2023 22:48:03 +0000
Message-ID: <203433.rc1306573752@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1306573752
X-GitHub-Login: SuperSandro2000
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

It could very easily slip by in the next update that we forgot to update this list...
