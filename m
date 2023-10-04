From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:10:25 +0000
Message-ID: <250792.rc1345864978@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1335139696@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1335139696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345864978
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = pkgs.rkvm;
> +      defaultText = literalExpression "pkgs.rkvm";
> +      description = mdDoc ''
> +        The rkvm derivation to use.
> +      '';
> +    };
> +
> +    server = {

This was an intentional choice, it allows for better docs and a smaller diff if one component gets more unshared options.
