From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 06:41:44 +0000
Message-ID: <232862.rc1201612531@nixpkgs.nixlore.dev>
In-Reply-To: <232862.rc1200946318@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.rc1200946318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1201612531
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
> @@ -0,0 +1,176 @@
> [...]
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = lib.mdDoc ''
> +        Path to configuration file.
> +        When set this overrides the generated configuration from module options.
> +      '';
> +      example = "/root/nixos/secrets/gotosocial.yml";
> +    };

I've added `environmentFile` instead.
