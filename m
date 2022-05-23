From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/saleae-logic: init
Date: Mon, 23 May 2022 21:23:23 +0000
Message-ID: <174167.rc879876812@nixpkgs.nixlore.dev>
In-Reply-To: <174167.patch.91015fe19605@nixpkgs.nixlore.dev>
References: <174167@nixpkgs.nixlore.dev> <174167.patch.91015fe19605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174167#discussion_r879876812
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

This should probably mention you can also add version 1 here?

Right now, I'm using a cheap logic analyzer that only works with version 1, but I could assume I'd buy a new one (and then would want to use version 2).

We could probably even make this a list, so both can be added?
