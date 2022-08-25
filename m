From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Thu, 25 Aug 2022 18:09:22 +0000
Message-ID: <188273.rc955276156@nixpkgs.nixlore.dev>
In-Reply-To: <188273.rc955234355@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.rc955234355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r955276156
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -35,6 +35,30 @@ in
> [...]
> +        description = lib.mdDoc "Path to Klipper config file.";
> +      };
> +
> +      defaultConfig = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = lib.mdDoc ''
> +          Path to initial Klipper config. If config at `configPath` doesn't exist, this will be copied it it's place.

eeeeh, nobody likes oxford commas
