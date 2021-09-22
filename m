From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-learn-extra: init at 0.2.0
Date: Wed, 22 Sep 2021 14:37:12 +0000
Message-ID: <136634.rc714011295@nixpkgs.nixlore.dev>
In-Reply-To: <136634.rc707892980@nixpkgs.nixlore.dev>
References: <136634@nixpkgs.nixlore.dev> <136634.rc707892980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136634#discussion_r714011295
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn-extra/default.nix b/pkgs/development/python-modules/scikit-learn-extra/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, buildPythonPackage
> +, numpy
> +, cython
> +, scipy
> +, scikit-learn
> +, matplotlib
> +, pytestCheckHook
> +}:

Not really sure if alphabetic order is better than somewhat semantic grouping (libraries/library functions → *Inputs → options).
