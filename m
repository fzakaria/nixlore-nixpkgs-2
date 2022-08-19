From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Fri, 19 Aug 2022 01:44:15 +0000
Message-ID: <155426.rc949727914@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949581214@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949581214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949727914
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  ### Set networking config
> +  #
> +  networking = {
> +    usePredictableInterfaceNames = false;
> +    useDHCP = false;
> +    interfaces.eth0.useDHCP = true;

Tested and implemented in 146dbfbf482
