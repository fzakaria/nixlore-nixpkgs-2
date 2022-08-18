From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 23:24:37 +0000
Message-ID: <155426.rc949677920@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949540043@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949540043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949677920
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -0,0 +1,77 @@
> [...]
> +    #
> +    kernelParams = [ "console=ttyS0,19200n8" ];
> +    kernelModules = [ "virtio_net" ];
> +
> +    loader = {
> +      ### Increase Timeout to Allow LISH Connection
> +      # NOTE: The image generator tries to set a timeout of 0, so we must force
> +      #

Fixed in e89f4951556
