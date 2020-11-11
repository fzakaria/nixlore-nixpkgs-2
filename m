From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Wed, 11 Nov 2020 11:57:49 +0000
Message-ID: <103393.rc521308106@nixpkgs.nixlore.dev>
In-Reply-To: <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev> <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#discussion_r521308106
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -0,0 +1,73 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable the vector daemon.
> +      '';
> +    };
> +
> +    package = mkOption {

There is only one version of `vector` packaged in nixpkgs and it has no variation. I can't imagine this option will ever be used.
