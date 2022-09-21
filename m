From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 21 Sep 2022 00:58:27 +0000
Message-ID: <189807.rc975935943@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r975935943
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,108 @@
> [...]
> +        type = types.package;
> +        example = literalExpression "pkgs.uptime-kuma";
> +        default = pkgs.uptime-kuma;
> +        defaultText = "pkgs.uptime-kuma";
> +        description = lib.mdDoc "Uptime Kuma package to use.";
> +      };
> +
> +      settings = lib.mkOption {

Please include an `example`.
