From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Wed, 11 Nov 2020 12:03:32 +0000
Message-ID: <103393.rc521310920@nixpkgs.nixlore.dev>
In-Reply-To: <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev> <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#discussion_r521310920
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -0,0 +1,73 @@
> [...]
> +      default = pkgs.vector;
> +      defaultText = "pkgs.vector";
> +      description = ''
> +        The vector package that should be used.
> +      '';
> +    };
> +
> +    user = mkOption {

I don't think this option is very useful. Maybe you should remove it.
