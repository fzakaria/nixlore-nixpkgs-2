From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Wed, 11 Aug 2021 22:11:03 +0000
Message-ID: <133539.rc687230036@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc687217711@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc687217711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r687230036
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "tests/test_tensorflow.py"
> +    "tests/test_theano.py"
> +  ];
> +
> +  meta = {
> +    description = "Python toolbox for optimization on Riemannian manifolds with support for automatic differentiation";
> +    homepage = "https://www.pymanopt.org/";
> +    license = lib.licenses.bsd3;

How a maintainer should be specified? Should I ask someone, leave a `maintainer = [ ];`, or fill in myself as a maintainer?
