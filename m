From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Mon, 28 Aug 2023 23:53:59 +0000
Message-ID: <249243.rc1308061762@nixpkgs.nixlore.dev>
In-Reply-To: <249243.rc1306472158@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.rc1306472158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1308061762
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -439,6 +439,19 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
>  checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
>  checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
>  
> +# Declaration positions
> +# Line should be present for direct options
> +checkConfigOutput '^[[:digit:]]+$' options.imported.nya.declarationsWithLocations.0.line ./declaration-positions.nix

changed
