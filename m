From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Wed, 05 Jul 2023 12:02:43 +0000
Message-ID: <241314.rc1253005512@nixpkgs.nixlore.dev>
In-Reply-To: <241314.patch.2fbb85e2c928@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev> <241314.patch.2fbb85e2c928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#discussion_r1253005512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -85,6 +85,25 @@ in {
> [...]
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +            Enables the (experimental) LXD UI.
> +          '';
> +        };
> +
> +        package = lib.mkOption {

Please use lib.mkPackageOption
