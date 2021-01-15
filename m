From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 15 Jan 2021 00:45:01 +0000
Message-ID: <108739.rc557792141@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r557792141
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -32,53 +30,74 @@ in {
> [...]
> +        The times must be specified as HH:MM in 24-hour format.
> +      '';
> +    };
> +
> +    latitude = mkOption {
> +      type = types.nullOr types.float;
> +      default = null;
> +      example = "0.0";

I don't know if this is a bug, but setting it as a float was making it not appear in manual.
