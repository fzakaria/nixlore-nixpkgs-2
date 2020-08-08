From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Sat, 08 Aug 2020 14:12:43 +0000
Message-ID: <94783.rc467468944@nixpkgs.nixlore.dev>
In-Reply-To: <94783.rc467346157@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.rc467346157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r467468944
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,184 @@
> [...]
> +      '';
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Extra contents appended to the jupyterhub configuration

added link and better description of what extraConfig is.
