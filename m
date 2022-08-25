From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 25 Aug 2022 13:15:16 +0000
Message-ID: <181484.rc954953836@nixpkgs.nixlore.dev>
In-Reply-To: <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r954953836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      '';
> +    };
> +
> +    autoUpgrade = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Automatically upgrade the mlflow backend store to new schema versions.

What happens if this is false and a new nixos commit brings a new version?
