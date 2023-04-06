From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 00:13:07 +0000
Message-ID: <221750.rc1159163638@nixpkgs.nixlore.dev>
In-Reply-To: <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159163638
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -3,7 +3,101 @@
> [...]
> +      default = false;
> +      example = true;
> +      description = lib.mdDoc ''
> +        Defines whether hourly snapshots should be created.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

Do we actually need this anymore? It seems like the `configs` option should just be able to handle everything.
