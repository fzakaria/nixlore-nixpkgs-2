From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Fri, 07 Aug 2020 21:30:42 +0000
Message-ID: <94783.rc467280837@nixpkgs.nixlore.dev>
In-Reply-To: <94783.rc467269117@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.rc467269117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r467280837
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +    };
> +
> +    jupyterhubEnv = mkOption {
> +      type = types.package;
> +      default = (pkgs.python3.withPackages (p: with p; [
> +        pkgs.python3Packages.jupyterhub
> +        pkgs.python3Packages.jupyterhub-systemdspawner
> +      ]));

done.
