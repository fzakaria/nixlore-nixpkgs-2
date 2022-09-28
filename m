From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Wed, 28 Sep 2022 04:28:18 +0000
Message-ID: <189176.rc981930528@nixpkgs.nixlore.dev>
In-Reply-To: <189176.rc968953489@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.rc968953489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r981930528
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -118,23 +118,52 @@ let
> [...]
> +          differently.
> +        '';
> +      };
> +
> +      mtu = mkOption {
> +        default = null;
> +        type = with types; nullOr int;
> +        example = "1280";

Do you forget to change this?
