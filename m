From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-bayesnet: init at 0.1
Date: Fri, 09 Apr 2021 16:22:01 +0000
Message-ID: <116934.rc610756171@nixpkgs.nixlore.dev>
In-Reply-To: <116934.rc597906583@nixpkgs.nixlore.dev>
References: <116934@nixpkgs.nixlore.dev> <116934.rc597906583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116934#discussion_r610756171
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0x1kisvj7221cxfzmwplx3xlwbavl636fpncnjh7gghp1af71clw";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx sphinxcontrib-tikz ];
> +
> +  # No tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "sphinxcontrib.bayesnet" ];

Can't see anything special in the other similar packages:

- sphinxcontrib-bibtex
- sphinxcontrib-autoapi
- sphinxcontrib-blockdiag

To name a few. (Didn't check all.)
