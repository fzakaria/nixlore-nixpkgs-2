From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Fri, 07 Aug 2020 21:30:31 +0000
Message-ID: <94783.rc467280674@nixpkgs.nixlore.dev>
In-Reply-To: <94783.rc467265267@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.rc467265267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r467280674
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +        pkgs.python3Packages.jupyterhub-systemdspawner
> +      ]));
> +      description = ''
> +        Python environment to run jupyterhub
> +
> +        Customizing will affect the packages available in the hub and
> +        proxy. This will allow packages to be available for the
> +        extraConfig that you may need.

mentioned this in the two `jupyter*Env` configuration
