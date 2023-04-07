From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minipro: init
Date: Fri, 07 Apr 2023 15:56:58 +0000
Message-ID: <223447.rc1160796930@nixpkgs.nixlore.dev>
In-Reply-To: <223447.rc1160785865@nixpkgs.nixlore.dev>
References: <223447@nixpkgs.nixlore.dev> <223447.rc1160785865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223447#discussion_r1160796930
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/minipro.nix b/nixos/modules/programs/minipro.nix
> @@ -0,0 +1,32 @@
> [...]
> +      };
> +
> +      package = mkOption {
> +        default = pkgs.minipro;
> +        defaultText = literalExpression "pkgs.minipro";
> +        description = mdDoc "Minipro package to use.";
> +        type = types.package;
> +      };

Did not know about `mkPackageOptionMD`, definitely noted!

Also went ahead and fixed the merge conflict.
