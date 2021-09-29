From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pict-rs: add module + package fixes
Date: Wed, 29 Sep 2021 13:58:52 +0000
Message-ID: <139868.rc718544642@nixpkgs.nixlore.dev>
In-Reply-To: <139868.rc718468181@nixpkgs.nixlore.dev>
References: <139868@nixpkgs.nixlore.dev> <139868.rc718468181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139868#discussion_r718544642
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
> @@ -0,0 +1,45 @@
> [...]
> +      type = types.port;
> +      default = 8080;
> +      description = ''
> +        The port which to bind the service to.
> +      '';
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {

you're right!
