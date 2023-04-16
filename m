From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sun, 16 Apr 2023 20:47:46 +0000
Message-ID: <207039.rc1168017979@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1167934150@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1167934150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1168017979
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -365,22 +326,45 @@ in
> [...]
>          example = "/dev/vda";
>          description =
>            lib.mdDoc ''
> -            The disk to be used for the root filesystem.
> +            The disk to be used for the boot filesystem.
> +            By default, it is the same disk as the root filesystem.
> +          '';
> +        };

Applied!
