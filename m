From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-intl: init at 2.0.1
Date: Wed, 25 Nov 2020 01:11:25 +0000
Message-ID: <99544.rc530044117@nixpkgs.nixlore.dev>
In-Reply-To: <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
References: <99544@nixpkgs.nixlore.dev> <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99544#discussion_r530044117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-intl/default.nix b/pkgs/development/python-modules/sphinx-intl/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, Babel
> +, click
> +, sphinx
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-intl";
> +  version = "2.0.1";

Please disable it before Python 3.5:

```
ERROR: Package 'sphinx-intl' requires a different Python: 2.7.18 not in '>=3.5'
```
