From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numpyro: 0.11.0 -> 0.12.1
Date: Thu, 17 Aug 2023 18:01:41 +0000
Message-ID: <246761.rc1297566449@nixpkgs.nixlore.dev>
In-Reply-To: <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
References: <246761@nixpkgs.nixlore.dev> <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246761#discussion_r1297566449
X-GitHub-Login: samuela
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

in that case let's report upstream and link to the issue in a code comment here
