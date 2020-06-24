From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Wed, 24 Jun 2020 13:55:37 +0000
Message-ID: <91372.rc444911829@nixpkgs.nixlore.dev>
In-Reply-To: <91372.rc444823638@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.rc444823638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444911829
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +            apnPass = mkOption {
> +              type = types.str;
> +              default = "";
> +              example = "password";
> +              description = ''
> +                An optional password to use for APN authentication. Note that any
> +                password specified here will be persisted in the Nix store.

Done.
