From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Sun, 25 Dec 2022 18:55:23 +0000
Message-ID: <207108.rc1056987506@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1056987506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
> @@ -0,0 +1,42 @@
> [...]
> +      '';
> +    };
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.nix-monitored;
> +      defaultText = literalExpression "pkgs.nix-monitored";
> +      description = mdDoc ''
> +        This option specifies the Nix-Monitored package instance to use.

```suggestion
        This option specifies the Nix-Monitored package to use.
```
also there is mkPackageOption
