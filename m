From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Wed, 03 Nov 2021 14:52:34 +0000
Message-ID: <144013.rc742022978@nixpkgs.nixlore.dev>
In-Reply-To: <144013.rc741754832@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.rc741754832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r742022978
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,165 @@
> [...]
> +        default = "virtio=00:00:00:00:00:00,bridge=vmbr0,firewall=1";
> +        description = ''
> +          Configuration for the default interface. When restoring from VMA, check the
> +          "unique" box to ensure device mac is randomized.
> +        '';
> +      };
> +      serial0 = mkOption {
> +        type = types.enum [ "socket" ];

Whoops, that was supposed to be commas. Good catch.
