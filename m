From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Sun, 07 Nov 2021 14:38:05 +0000
Message-ID: <144013.rc744268304@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r744268304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,169 @@
> [...]
> +        '';
> +      };
> +      serial0 = mkOption {
> +        type = types.str;
> +        default = "socket";
> +        example = "/dev/ttyS0";
> +        description = ''
> +          Create a serial device inside the VM (n is 0 to 3), and pass through a host serial device (i.e. /dev/ttyS0),

```suggestion
          Create a serial device inside the VM (n is 0 to 3), and pass through a host serial device (i.e. /dev/ttyS0),
```
