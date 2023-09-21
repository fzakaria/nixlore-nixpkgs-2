From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Thu, 21 Sep 2023 12:37:31 +0000
Message-ID: <249464.rc1332985393@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305963666@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305963666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1332985393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/default.nix b/pkgs/development/python-modules/kikit/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +let
> +  properCaseName = "KiKit";
> +  solidpython = callPackage ./solidpython { };
> +
> +  # https://github.com/yaqwsx/KiKit/issues/574
> +  # copy-pasted from nixpkgs#8d8e62e74f511160a599471549a98bc9e4f4818d
> +  shapely = callPackage ./shapely { };

> shapely is [already in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/shapely/default.nix?rgh-link-date=2023-08-28T06%3A28%3A43Z). We need a much older version here. Does this address your concern, please?

Then kitkit needs to move out of pythonPackages.
