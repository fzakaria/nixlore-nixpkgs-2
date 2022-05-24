From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/saleae-logic: init
Date: Tue, 24 May 2022 19:42:33 +0000
Message-ID: <174167.rc880887642@nixpkgs.nixlore.dev>
In-Reply-To: <174167.rc879876812@nixpkgs.nixlore.dev>
References: <174167@nixpkgs.nixlore.dev> <174167.rc879876812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174167#discussion_r880887642
X-GitHub-Login: chivay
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

To be honest, it doesn't really matter. Both packages contain the same udev rules, so if your analyzer only supports Logic 1.x it should still work file.
