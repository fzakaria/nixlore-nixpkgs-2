From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Fri, 09 Sep 2022 22:48:52 +0000
Message-ID: <190496.rc967526706@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967526706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,162 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.kthxbye;
> +      defaultText = literalExpression "pkgs.kthxbye";
> +      description = mdDoc ''
> +        The kthxbye package that should be used.
> +      '';
> +      example = literalExpression "pkgs.kthxbye_old";

```suggestion
```
that wouldn't work so it is better to not include an example here
