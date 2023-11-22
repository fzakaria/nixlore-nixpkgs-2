From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Wed, 22 Nov 2023 01:01:12 +0000
Message-ID: <246897.rc1401383194@nixpkgs.nixlore.dev>
In-Reply-To: <246897.patch.4418de496f83@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev> <246897.patch.4418de496f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#discussion_r1401383194
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -238,6 +245,17 @@ in {
>        '';
>      };
>  
> +    mirroredBoots = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;

`grub.nix`'s [mirroredBoots' type](https://github.com/NixOS/nixpkgs/blob/ec6cc9c826e08ec1aa4212c40ad92eb5186a9053/nixos/modules/system/boot/loader/grub/grub.nix#L235) is more sophisticated, maybe it would be more correct to use the same or a subset.
