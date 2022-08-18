From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 19:56:34 +0000
Message-ID: <155426.rc949541003@nixpkgs.nixlore.dev>
In-Reply-To: <155426.patch.7255cc30da0a@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.patch.7255cc30da0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949541003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -0,0 +1,77 @@
> [...]
> +    permitRootLogin = "prohibit-password";
> +    passwordAuthentication = mkDefault false;
> +  };
> +
> +  ### Set networking config
> +  #
> +  networking = {
> +    usePredictableInterfaceNames = false;

We are sure we want to set this?
