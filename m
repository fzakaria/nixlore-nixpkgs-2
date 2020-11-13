From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 13 Nov 2020 16:10:34 +0000
Message-ID: <101454.rc523050359@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc511007350@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc511007350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r523050359
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -179,50 +181,113 @@ in {
> [...]
> +      blx_fix ${firmwareOdroidC4}/bl30.bin zero_tmp bl30_zero.bin \
> +              ${firmwareOdroidC4}/bl301.bin bl301_zero.bin \
> +              bl30_new.bin bl30
> +      blx_fix ${firmwareOdroidC4}/bl2.bin zero_tmp bl2_zero.bin \
> +              ${firmwareOdroidC4}/acs.bin bl21_zero.bin \
> +              bl2_new.bin bl2
> +
> +      ${firmwareOdroidC4}/aml_encrypt_g12a --bl30sig --input bl30_new.bin \

I will keep watching for it.
