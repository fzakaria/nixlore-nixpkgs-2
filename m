From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Mon, 29 Jun 2020 11:19:40 +0000
Message-ID: <91734.rc446893322@nixpkgs.nixlore.dev>
In-Reply-To: <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r446893322
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +        default = "/var/lib/keycloak";
> +        description = ''
> +          The location keycloak (and underlying JBoss/Wildfly) information
> +          (configuration, logs, data) is stored.
> +        '';
> +      };
> +
> +      user = mkOption {

`DynamicUser` might be a good thing to consider here.
