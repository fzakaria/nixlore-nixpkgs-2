From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Wed, 03 Nov 2021 14:53:45 +0000
Message-ID: <144013.rc742024262@nixpkgs.nixlore.dev>
In-Reply-To: <144013.rc741765803@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.rc741765803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r742024262
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,165 @@
> [...]
> +        '';
> +      };
> +      scsihw = mkOption {
> +        type = types.str;
> +        default = "virtio-scsi-pci";
> +        example = "lsi";
> +        description = ''
> +          SCSI controller type. Must be one of the supported values given in https://pve.proxmox.com/wiki/Qemu/KVM_Virtual_Machines

won't markdown syntax work here?
