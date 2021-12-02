From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 18:25:28 +0000
Message-ID: <148186.rc761359978@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc761345531@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc761345531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761359978
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,66 @@
> [...]
> +        example = 8192;
> +        description = ''
> +          The base size of the QCOW2 image in MiB.
> +        '';
> +      };
> +      additionalImageSpace = mkOption {
> +        type = types.int;
> +        default = 0;

I got the idea to put it on 0 by default because of this: https://github.com/NixOS/nixpkgs/blob/c423a379bbe2e6c479087b6008962d8a35b89e1c/nixos/modules/virtualisation/qemu-vm.nix#L280
