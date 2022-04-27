From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 02:30:26 +0000
Message-ID: <170528.rc859321715@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859308457@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859308457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859321715
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
> @@ -39,6 +39,17 @@
>          # Supported in newer board revisions
>          arm_boost=1
>  
> +        [cm4]
> +        kernel=u-boot-rpi4.bin
> +        enable_gic=1
> +        armstub=armstub8-gic.bin
> +        disable_overscan=1

But the other options in the cm4 section, which are duplicated from the rpi4 section. Those shouldn't be needed, right?
