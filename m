From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Thu, 27 Jul 2023 00:35:21 +0000
Message-ID: <245511.rc1275608738@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275600995@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275608738
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,65 @@
> [...]
> +      default = null;
> +      description = lib.mdDoc "Flash sector size.";
> +    };
> +    numsec = lib.mkOption {
> +      type = with lib.types; nullOr ints.positive;
> +      default = null;
> +      description = lib.mdDoc "Number of sectors";
> +    };

Nix have float support, but not hexadecimal? What??
