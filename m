From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/chisel-server: add module
Date: Wed, 02 Nov 2022 21:59:03 +0000
Message-ID: <193553.rc1012333016@nixpkgs.nixlore.dev>
In-Reply-To: <193553.rc992746672@nixpkgs.nixlore.dev>
References: <193553@nixpkgs.nixlore.dev> <193553.rc992746672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193553#discussion_r1012333016
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/chisel-server.nix b/nixos/modules/services/networking/chisel-server.nix
> @@ -0,0 +1,99 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +      };
> +    };
> +  };
> +
> +  config = {
> +    systemd.services.chisel-server = mkIf cfg.enable {

This sound very reasonable. Thanks!
