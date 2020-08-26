From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterlab-git: init at 0.20.0
Date: Wed, 26 Aug 2020 20:07:00 +0000
Message-ID: <96399.rc477558733@nixpkgs.nixlore.dev>
In-Reply-To: <96399.rc477556617@nixpkgs.nixlore.dev>
References: <96399@nixpkgs.nixlore.dev> <96399.rc477556617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96399#discussion_r477558733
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

They do include checks. However, they didn't run on the NixOS VM I am working on. I'll download from source on my machine and see if the tests work. If they don't, I'll check out the pythonImportsCheck stuff. Thanks!
