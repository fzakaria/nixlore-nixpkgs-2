From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm device name cleanup
Date: Fri, 03 Jul 2020 19:42:26 +0000
Message-ID: <92205.rc449690822@nixpkgs.nixlore.dev>
In-Reply-To: <92205.rc449684001@nixpkgs.nixlore.dev>
References: <92205@nixpkgs.nixlore.dev> <92205.rc449684001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449690822
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -46,6 +46,12 @@ let
>          description = "Extra options passed to device flag.";
>        };
>  
> +      name = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = "A name.  Not passed to qemu.";

Fixed.
