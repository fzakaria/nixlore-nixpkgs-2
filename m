From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flax: init at 0.3.6
Date: Thu, 06 Jan 2022 21:49:27 +0000
Message-ID: <153761.rc779888228@nixpkgs.nixlore.dev>
In-Reply-To: <153761.rc779881935@nixpkgs.nixlore.dev>
References: <153761@nixpkgs.nixlore.dev> <153761.rc779881935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153761#discussion_r779888228
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # dependencies that are not packaged in `nixpkgs` (`clu`, `jgraph`,
> +    # `tensorflow_datasets`, `vocabulary`) so the benefits of trying to run them
> +    # would be limited anyway.
> +    "examples/*"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Flax is a neural network library for JAX designed for flexibility.";

I typically just use the first sentence from the "Description / Overview" section in README to let the authors describe their package in the words they prefer. But no strong preferences from my side, changed to your suggestion.
