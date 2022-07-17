From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 17:56:38 +0000
Message-ID: <181819.rc922875690@nixpkgs.nixlore.dev>
In-Reply-To: <181819.patch.c1e4b68da91c@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev> <181819.patch.c1e4b68da91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#discussion_r922875690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icoextract/default.nix b/pkgs/development/python-modules/icoextract/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pefile
> +    pillow
> +  ];
> +
> +  # no tests in pypi tarball
> +  doCheck = false;

Then the package must be fetched from github https://github.com/jlu5/icoextract/tree/master/tests

Also add a pythonImportsCheck
