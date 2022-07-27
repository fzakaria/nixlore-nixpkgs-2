From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Wed, 27 Jul 2022 21:50:46 +0000
Message-ID: <183086.rc931610853@nixpkgs.nixlore.dev>
In-Reply-To: <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev> <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#discussion_r931610853
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pypi/default.nix b/pkgs/development/python-modules/pytest-pypi/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, buildPythonPackage
> +, six
> +, flask
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-pypi";

Not sure there's any value in adding this package, it's so unmaintained it's not even used by the pipenv tests which is presumably the intention of adding this in the first place.
