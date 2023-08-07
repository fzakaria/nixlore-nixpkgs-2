From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Mon, 07 Aug 2023 19:09:14 +0000
Message-ID: <208665.rc1286288776@nixpkgs.nixlore.dev>
In-Reply-To: <208665.patch.c7a324364e7d@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev> <208665.patch.c7a324364e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#discussion_r1286288776
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fast-histogram/default.nix b/pkgs/development/python-modules/fast-histogram/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    hypothesis
> +    pytest-cov
> +  ];
> +  pytestFlagsArray = [ "${builtins.placeholder "out"}/${python.sitePackages}" ];
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

```suggestion
  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
