From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bqplot: init at 0.12.36
Date: Wed, 22 Feb 2023 03:34:26 +0000
Message-ID: <217583.rc1113792006@nixpkgs.nixlore.dev>
In-Reply-To: <217583.rc1113782466@nixpkgs.nixlore.dev>
References: <217583@nixpkgs.nixlore.dev> <217583.rc1113782466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217583#discussion_r1113792006
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ipywidgets
> +    numpy
> +    pandas
> +    traitlets
> +    traittypes
> +  ];
> +
> +  # no tests in PyPI dist

Of course I would prefer this, but as usual with these ipy*/jupyter packages it's not immediately obvious how to get the javascript files to be built/included in the right way.
