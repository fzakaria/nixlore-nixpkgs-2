From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/saleae-logic: init
Date: Wed, 25 May 2022 13:15:20 +0000
Message-ID: <174167.rc881639100@nixpkgs.nixlore.dev>
In-Reply-To: <174167.rc879876812@nixpkgs.nixlore.dev>
References: <174167@nixpkgs.nixlore.dev> <174167.rc879876812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174167#discussion_r881639100
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/saleae-logic.nix b/nixos/modules/hardware/saleae-logic.nix
> @@ -0,0 +1,31 @@
> [...]
> +    };
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.saleae-logic-2;
> +      defaultText = lib.literalExpression "pkgs.saleae-logic-2";
> +      description = ''
> +        Saleae Logic package to use.

Indeed!
