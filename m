From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numpyro: 0.11.0 -> 0.12.1
Date: Fri, 18 Aug 2023 14:06:13 +0000
Message-ID: <246761.rc1298495456@nixpkgs.nixlore.dev>
In-Reply-To: <246761.rc1297566449@nixpkgs.nixlore.dev>
References: <246761@nixpkgs.nixlore.dev> <246761.rc1297566449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246761#discussion_r1298495456
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      scipy
> +      torchvision
> +    ];
> +
> +    doCheck = true;
> +
> +    # Those tests fail for non-Nixos related reasons (so probably also upstream).
> +    # The exact same tests fail in a classic venv-based setup.

Done :)
