From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Tue, 30 Mar 2021 13:45:59 +0000
Message-ID: <101454.rc604111089@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r604111089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    filesToInstall = [
> +      "build/board/hardkernel/odroidc4/firmware/acs.bin" "build/scp_task/bl301.bin"
> +      "fip/g12a/bl2.bin" "fip/g12a/bl30.bin" "fip/g12a/bl31.img"
> +      "fip/g12a/ddr3_1d.fw" "fip/g12a/ddr4_1d.fw" "fip/g12a/ddr4_2d.fw"
> +      "fip/g12a/lpddr3_1d.fw" "fip/g12a/lpddr4_1d.fw" "fip/g12a/lpddr4_2d.fw"
> +      "fip/g12a/diag_lpddr4.fw" "fip/g12a/piei.fw" "fip/g12a/aml_ddr.fw"
> +      "sd_fuse/sd_fusing.sh"

```suggestion
      "build/board/hardkernel/odroidc4/firmware/acs.bin"
      "build/scp_task/bl301.bin"
      "fip/g12a/bl2.bin"
      "fip/g12a/bl30.bin"
      "fip/g12a/bl31.img"
      "fip/g12a/ddr3_1d.fw"
      "fip/g12a/ddr4_1d.fw"
      "fip/g12a/ddr4_2d.fw"
      "fip/g12a/lpddr3_1d.fw"
      "fip/g12a/lpddr4_1d.fw"
      "fip/g12a/lpddr4_2d.fw"
      "fip/g12a/diag_lpddr4.fw"
      "fip/g12a/piei.fw"
      "fip/g12a/aml_ddr.fw"
      "sd_fuse/sd_fusing.sh"
```
