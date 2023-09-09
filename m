From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sat, 09 Sep 2023 20:58:20 +0000
Message-ID: <254114.rc1320653305@nixpkgs.nixlore.dev>
In-Reply-To: <254114.rc1320468937@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev> <254114.rc1320468937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#discussion_r1320653305
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    pip
> +    black
> +    unidecode
> +    sphinx
> +  ];

It seems black wasn't required at all to build it at all, despite being declared in the `pyproject.toml` (alongside several other extraneous formatters for test dependencies)
