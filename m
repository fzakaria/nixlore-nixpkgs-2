From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penelope: init at 0.9.2
Date: Wed, 27 Sep 2023 22:25:06 +0000
Message-ID: <240422.rc1339288039@nixpkgs.nixlore.dev>
In-Reply-To: <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
References: <240422@nixpkgs.nixlore.dev> <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240422#discussion_r1339288039
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/penelope/default.nix b/pkgs/development/python-modules/penelope/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      name='penelope',
> +      version='${version}',
> +      scripts=[
> +        'penelope.py',
> +      ],
> +    )
> +    EOF
> +  '';

Please submit this as a PR upstream and then fetch the commit using `fetchpatch`. Also please consider using `pyproject.toml` (see PEP 517) instead of `setup.py`. If you do so then `format = "pyproject";` or `pyproject = true;` will be needed,
