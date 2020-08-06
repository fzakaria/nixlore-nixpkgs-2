From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Thu, 06 Aug 2020 17:47:05 +0000
Message-ID: <94783.rc466582956@nixpkgs.nixlore.dev>
In-Reply-To: <94783.patch.85f051d48f96@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev> <94783.patch.85f051d48f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#discussion_r466582956
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyterhub/default.nix b/nixos/modules/services/development/jupyterhub/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    extraConfig = mkOption {
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Extra contents appended to the jupyterhub configuration
> +      '';
> +    };

do you mind making a small example for this one, they help me immensely
