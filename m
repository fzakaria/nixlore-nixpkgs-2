From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 21:39:54 +0000
Message-ID: <249243.rc1299438763@nixpkgs.nixlore.dev>
In-Reply-To: <249243.rc1299363504@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.rc1299363504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1299438763
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/freeform-submodules.nix b/lib/tests/modules/freeform-submodules.nix
> @@ -3,6 +3,9 @@
>    options.fooDeclarations = lib.mkOption {
>      default = (options.free.type.getSubOptions [])._freeformOptions.foo.declarations;
>    };
> +  options.fooDeclarationsLoc = lib.mkOption {
> +    default = (options.free.type.getSubOptions [])._freeformOptions.foo.declarationsWithLocations;
> +  };

moved.
