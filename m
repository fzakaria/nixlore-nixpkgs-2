From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flax: init at 0.3.6
Date: Thu, 06 Jan 2022 21:37:34 +0000
Message-ID: <153761.rc779881935@nixpkgs.nixlore.dev>
In-Reply-To: <153761.patch.7894aee1a3ce@nixpkgs.nixlore.dev>
References: <153761@nixpkgs.nixlore.dev> <153761.patch.7894aee1a3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153761#discussion_r779881935
X-GitHub-Login: fabaff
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

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes.

```suggestion
    description = "Neural network library for JAX";
```

I suggest to skip the "marketing" parts. For upstream it's "flexibility" for the average user perhaps "complexity".
