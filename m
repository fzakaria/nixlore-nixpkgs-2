From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Fri, 07 Aug 2020 17:34:54 +0000
Message-ID: <94783.rc467177141@nixpkgs.nixlore.dev>
In-Reply-To: <94783.rc466376437@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.rc466376437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r467177141
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        pkgs.python3Packages.jupyterhub-systemdspawner
> +      ];
> +      description = ''
> +        Python environment to run jupyterhub
> +      '';
> +    };
> +
> +    # TODO do work here

Yes this work now shares kernel instantiation with the jupyter module.
