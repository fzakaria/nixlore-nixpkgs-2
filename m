From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Tue, 02 Nov 2021 14:42:33 +0000
Message-ID: <144013.rc741134083@nixpkgs.nixlore.dev>
In-Reply-To: <144013.rc741080317@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.rc741080317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741134083
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,168 @@
> [...]
> +          type = types.str;
> +          default = "nixos-${config.system.nixos.label}";
> +          description = ''
> +            VM name
> +          '';
> +        };
> +        net0 = mkOption {
> +          type = types.str;

As of now there are 9 instances of this type, across 6 modules in nixpgs. You'd think comma separated strings are more common than that...
