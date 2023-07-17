From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sphinxcontrib-details-directive: init at 0.1.0
Date: Mon, 17 Jul 2023 18:30:55 +0000
Message-ID: <242895.rc1265755293@nixpkgs.nixlore.dev>
In-Reply-To: <242895.rc1265725625@nixpkgs.nixlore.dev>
References: <242895@nixpkgs.nixlore.dev> <242895.rc1265725625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242895#discussion_r1265755293
X-GitHub-Login: toastal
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

```
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.12, pytest-7.2.1, pluggy-1.0.0
rootdir: /build/sphinxcontrib-details-directive-0.1.0, configfile: setup.cfg
collected 0 items                                                              

============================ no tests ran in 0.01s =============================
/nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
I'm not sure what to do with this and it fails to run.
