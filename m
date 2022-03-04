From: "bartsch" <bartsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: Add Olimex A20 OLinuXino Lime2 with eMMC
Date: Fri, 04 Mar 2022 09:02:24 +0000
Message-ID: <162605.rc819384867@nixpkgs.nixlore.dev>
In-Reply-To: <162605.rc818859099@nixpkgs.nixlore.dev>
References: <162605@nixpkgs.nixlore.dev> <162605.rc818859099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162605#discussion_r819384867
X-GitHub-Login: bartsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -139,6 +139,12 @@ in {
>      filesToInstall = ["u-boot-sunxi-with-spl.bin"];
>    };
>  
> +  ubootA20OlinuxinoLime2 = buildUBoot {

Just noticed, [ubootOlimexA64Olinuxino](https://github.com/NixOS/nixpkgs/blob/ddafcd3f7a01110e0308c984f9437bae2ae17e6b/pkgs/misc/uboot/default.nix#L277) is missing the "EMMC" too.
