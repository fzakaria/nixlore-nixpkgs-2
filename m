From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Wed, 05 Jul 2023 22:38:48 +0000
Message-ID: <181484.rc1253722806@nixpkgs.nixlore.dev>
In-Reply-To: <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r1253722806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      example = literalExpression ''
> +        {
> +          serve-artifacts = true;
> +        }
> +      '';
> +    };
> +
> +    package = mkOption {

Please use mkPackageOption
