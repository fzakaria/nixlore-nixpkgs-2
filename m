From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: Add Olimex A20 OLinuXino Lime2 with eMMC
Date: Thu, 03 Mar 2022 16:54:59 +0000
Message-ID: <162605.rc818859099@nixpkgs.nixlore.dev>
In-Reply-To: <162605.patch.3cee68f91680@nixpkgs.nixlore.dev>
References: <162605@nixpkgs.nixlore.dev> <162605.patch.3cee68f91680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162605#discussion_r818859099
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -139,6 +139,12 @@ in {
>      filesToInstall = ["u-boot-sunxi-with-spl.bin"];
>    };
>  
> +  ubootA20OlinuxinoLime2 = buildUBoot {

```suggestion
  ubootA20OlinuxinoLime2EMMC = buildUBoot {
```

The attribute name should represent the defconfig name correctly. I missed that on my first pass. No, it's not needed to add the "non-eMMC" variant of the defconfig.
