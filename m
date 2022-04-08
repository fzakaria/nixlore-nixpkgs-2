From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grub legacy: remove
Date: Fri, 08 Apr 2022 10:17:17 +0000
Message-ID: <167204.rc845966120@nixpkgs.nixlore.dev>
In-Reply-To: <167204.rc841979938@nixpkgs.nixlore.dev>
References: <167204@nixpkgs.nixlore.dev> <167204.rc841979938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167204#discussion_r845966120
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -843,6 +814,7 @@ in
>  
>          See the boot.initrd.secrets option documentation for more information.
>        '')
> +      (mkRemovedOptionModule [ "boot" "loader" "grub" "version" ] "Support for version 0.9x of GRUB was removed after being unsupported upstream for around a decade")

Oh, I didn't think of that… I'll implement one of the suggestions or try to come up with something else to not cause churn, once we figure out if we don't need to keep this to support the AWS overlords decisions.
