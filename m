From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:13:50 +0000
Message-ID: <140669.rc778359922@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d0c75297144d@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d0c75297144d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778359922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -663,6 +665,15 @@ in
> [...]
>        };
> 
> +    virtualisation.persistentBootDisk =
> +      mkOption {
> +        default = false;
> +        description = ''
> +          If enabled, changes written to <filename>/boot</filename> will be
> +          synced back to <filename>$TMPDIR/disk.img</filename>.

Can you maybe add a short sentence when you would want to enable this?
