From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sphinxcontrib-details-directive: init at 0.1.0
Date: Sun, 23 Jul 2023 20:16:31 +0000
Message-ID: <242895.rc1271552757@nixpkgs.nixlore.dev>
In-Reply-To: <242895.rc1265725625@nixpkgs.nixlore.dev>
References: <242895@nixpkgs.nixlore.dev> <242895.rc1265725625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242895#discussion_r1271552757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-details-directive/default.nix b/pkgs/development/python-modules/sphinxcontrib-details-directive/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    sha256 = "eL1qZ/eGohhoq/DmpZczQNfnpv1xsYkN6chW+Sh3s4s=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    sphinx
> +  ];
> +

I think the tests are not in the sdist and we would need to fetch from github to run them.
