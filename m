From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Mon, 26 Jul 2021 13:04:59 +0000
Message-ID: <130424.rc676584394@nixpkgs.nixlore.dev>
In-Reply-To: <130424.patch.19a763458d70@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev> <130424.patch.19a763458d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#discussion_r676584394
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
> @@ -0,0 +1,21 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix curl gnused -I nixpkgs=.
> +
> +# On Hackage every package description shows a category "Distributions" which
> +# lists a "NixOS" version.
> +# This script uploads a csv to hackage which will update the displayed versions
> +# based on the current versions in nixpkgs.  This happens with on simple http

```suggestion
# based on the current versions in nixpkgs. This happens with a simple http
```
