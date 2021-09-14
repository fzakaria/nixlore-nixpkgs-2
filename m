From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-learn-extra: init at 0.2.0
Date: Tue, 14 Sep 2021 04:08:16 +0000
Message-ID: <136634.rc707892980@nixpkgs.nixlore.dev>
In-Reply-To: <136634.patch.a9bb7b02c99b@nixpkgs.nixlore.dev>
References: <136634@nixpkgs.nixlore.dev> <136634.patch.a9bb7b02c99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136634#discussion_r707892980
X-GitHub-Login: samuela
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

nit: alphabetize
