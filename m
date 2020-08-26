From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterlab-git: init at 0.20.0
Date: Wed, 26 Aug 2020 20:41:21 +0000
Message-ID: <96399.rc477576521@nixpkgs.nixlore.dev>
In-Reply-To: <96399.rc477556617@nixpkgs.nixlore.dev>
References: <96399@nixpkgs.nixlore.dev> <96399.rc477556617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96399#discussion_r477576521
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-git/default.nix b/pkgs/development/python-modules/jupyterlab-git/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0qs3wrcils07xlz698xr7giqf9v63n2qb338mlh7wql93rmjg45i";
> +  };
> +
> +  propagatedBuildInputs = [ notebook nbdime git ];
> +
> +  doCheck = false;
> +

I was able to run all of the tests on my machine (ignoring the async ones) but on the NixOS VM it gave weird errors for the `test_handlers.py` file so I ignored that one. I also added the `pythonImportsCheck` but I can remove that if you think it is unnecessary.
