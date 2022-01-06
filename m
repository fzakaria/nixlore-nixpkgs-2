From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flax: init at 0.3.6
Date: Thu, 06 Jan 2022 21:43:35 +0000
Message-ID: <153761.rc779885212@nixpkgs.nixlore.dev>
In-Reply-To: <153761.patch.7894aee1a3ce@nixpkgs.nixlore.dev>
References: <153761@nixpkgs.nixlore.dev> <153761.patch.7894aee1a3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153761#discussion_r779885212
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    matplotlib
> +    msgpack
> +    numpy
> +    optax
> +  ];

The `setup.py` file is mentioning [additional requirements](https://github.com/google/flax/blob/v0.3.6/setup.py#L27-L33).
