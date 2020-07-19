From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Sun, 19 Jul 2020 00:09:15 +0000
Message-ID: <91734.rc456840918@nixpkgs.nixlore.dev>
In-Reply-To: <91734.rc446894518@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.rc446894518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r456840918
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +        type = types.package;
> +        default = pkgs.keycloak;
> +        defaultText = "pkgs.keycloak";
> +        example = literalExample "pkgs.keycloak";
> +        description = "Package that should be used for keycloak";
> +      };
> +
> +      jbossBaseDir = mkOption {

When you say configuration can be immutable, what level of configuration are you thinking of?
Most usage supposes management of realms/clients/users/etc dynamically- are you thinking of the files listed above?
