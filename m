From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sphinxcontrib-details-directive: init at 0.1.0
Date: Mon, 17 Jul 2023 18:02:18 +0000
Message-ID: <242895.rc1265725625@nixpkgs.nixlore.dev>
In-Reply-To: <242895.patch.d9028822ecda@nixpkgs.nixlore.dev>
References: <242895@nixpkgs.nixlore.dev> <242895.patch.d9028822ecda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242895#discussion_r1265725625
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

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
  ];

```

we always want to run tests via pytest not setup.py check
