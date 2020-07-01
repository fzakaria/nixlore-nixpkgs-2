From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: add option for configuring OpenLDAP package to use
Date: Wed, 01 Jul 2020 19:49:40 +0000
Message-ID: <91963.rc448581626@nixpkgs.nixlore.dev>
In-Reply-To: <91963.rc448578334@nixpkgs.nixlore.dev>
References: <91963@nixpkgs.nixlore.dev> <91963.rc448578334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91963#discussion_r448581626
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -46,6 +46,15 @@ in
> [...]
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.openldap;
> +        description = ''
> +          Package to use for OpenLDAP. This can be overridden if
> +          custom modules or other similar features are necessary.

Cool, I've updated the description - what do you think?
