From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 30 Jul 2023 06:07:03 +0000
Message-ID: <218441.rc1278515540@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1118090304@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1118090304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1278515540
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -367,6 +367,16 @@ in
> [...]
> +        type = types.ints.positive;
> +        default = 120;
> +        description =
> +          lib.mdDoc ''
> +            The partition size in megabytes of the boot partition.
> +          '';
> +      };
> +

Done.
