From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest_xdist: fix build
Date: Fri, 04 Dec 2020 13:21:30 +0000
Message-ID: <105878.rc536094975@nixpkgs.nixlore.dev>
In-Reply-To: <105878.patch.46714a37b86f@nixpkgs.nixlore.dev>
References: <105878@nixpkgs.nixlore.dev> <105878.patch.46714a37b86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105878#discussion_r536094975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/1.nix b/pkgs/development/python-modules/pytest-xdist/1.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vh4ps32lp5ignch5adbl3pgchvigdfmrl6qpmhxih54wa1qw3il";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm pytest ];
> +  checkInputs = [ pytest filelock ];

Can we use pytestCheckHook here?
