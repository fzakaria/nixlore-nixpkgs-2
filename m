From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 14:59:35 +0000
Message-ID: <251598.rc1608488027@nixpkgs.nixlore.dev>
In-Reply-To: <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608488027
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -207,10 +295,268 @@ in
> [...]
> +          If this is not given but provisioning is enabled, the idm_admin password will be reset on each restart.
> +        '';
> +        example = "/run/secrets/kanidm-idm-admin-password";
> +        default = null;
> +        type = lib.types.nullOr lib.types.path;
> +      };
> +
> +      autoRemove = lib.mkOption {

This option is unused (I guess it’s best to just remove it).
