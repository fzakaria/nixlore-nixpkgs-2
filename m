From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 21:18:34 +0000
Message-ID: <254647.rc1323588794@nixpkgs.nixlore.dev>
In-Reply-To: <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323588794
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
> [...]
> +        };
> +        environmentFiles = mkOption {
> +          default = [];
> +          type = types.listOf types.path;
> +          example = [ "/run/secrets/network-manager.env" ];
> +          description = lib.mdDoc ''
> +            Files to load as environment file. Environment variables from this file
> +            will be substituted into the static configuration file using envsubst.

I honestly never heard of that specific tool maybe you can also add a docs link? (Definitely only a nice to have.)
