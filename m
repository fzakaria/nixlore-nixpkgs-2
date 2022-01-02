From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Sun, 02 Jan 2022 16:41:02 +0000
Message-ID: <140669.rc777231371@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d0c75297144d@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d0c75297144d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r777231371
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -662,6 +665,15 @@ in
>            '';
>        };
>  
> +    virtualisation.persistentBootDisk =
> +      mkOption {
> +        default = false;

Given that the above config unconditionally made a persistent boot disk before, should this default not be true?
