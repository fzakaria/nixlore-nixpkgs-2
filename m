From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Fri, 14 Jul 2023 16:07:44 +0000
Message-ID: <242952.rc1263901139@nixpkgs.nixlore.dev>
In-Reply-To: <242952.rc1260464761@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.rc1260464761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1263901139
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-9kAd3rbSctWEhAzB6RiQlbg5/uVxGIghYLus8hWzBFQ=";
> +  };
> +
> +  patches = [ ./use-nix-cmdstan-path.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace cmdstanpy/utils/cmdstan.py \

Here are some examples.
https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181562972
