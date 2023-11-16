From: "ifurther" <ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Thu, 16 Nov 2023 15:01:55 +0000
Message-ID: <208665.rc1395857688@nixpkgs.nixlore.dev>
In-Reply-To: <208665.rc1395605935@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev> <208665.rc1395605935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#discussion_r1395857688
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpl-scatter-density/default.nix b/pkgs/development/python-modules/mpl-scatter-density/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  propagatedBuildInputs = [ matplotlib numpy fast-histogram ];
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov

I recheck it and it only use for tox env
