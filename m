From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Fri, 20 May 2022 10:35:50 +0000
Message-ID: <173141.rc878001022@nixpkgs.nixlore.dev>
In-Reply-To: <173141.rc877308524@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.rc877308524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r878001022
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +
> +    docstring-parser
> +    isort
> +    marshmallow
> +    pytest-cov
> +    sphinx

No. `deal` has a [sphinx integration](https://github.com/life4/deal/blob/master/docs/details/docs.md#sphinx-autodoc) which [gets checked](https://github.com/life4/deal/blob/a3b7ff4666424dca1a811812053f0ddea30e9889/tests/test_sphinx.py). Building the docs requires [a different command](https://github.com/life4/deal/blob/84832dfd30938a02abd3fe32ee834c86af1dc47d/Taskfile.yml#L104)
