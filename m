From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mchprs: init at 0.4.1, nixos/mchprs: init module
Date: Sun, 02 Jul 2023 21:22:05 +0000
Message-ID: <240913.rc1249789102@nixpkgs.nixlore.dev>
In-Reply-To: <240913.patch.04c830db01dc@nixpkgs.nixlore.dev>
References: <240913@nixpkgs.nixlore.dev> <240913.patch.04c830db01dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240913#discussion_r1249789102
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mchprs.nix b/nixos/modules/services/games/mchprs.nix
> @@ -0,0 +1,343 @@
> [...]
> +        '';
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.mchprs;
> +        defaultText = literalExpression "pkgs.mchprs";
> +        example = literalExpression "pkgs.mchprs";

```suggestion
```
