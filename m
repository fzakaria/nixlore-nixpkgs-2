From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Mon, 02 Aug 2021 12:40:59 +0000
Message-ID: <132319.rc680936745@nixpkgs.nixlore.dev>
In-Reply-To: <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r680936745
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +        type = types.listOf types.package;
> +        description = ''
> +          List of packages for which to generate rules to allow connections
> +          from all processes that are located below
> +          a package's store path.  Intended for process rules
> +          which should survive NixOS updates.
> +        '';
> +        default = with pkgs; [ nix ];

I believe the same comment about `default` above applies here as well...
