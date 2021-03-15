From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Mon, 15 Mar 2021 00:13:03 +0000
Message-ID: <116325.rc593985557@nixpkgs.nixlore.dev>
In-Reply-To: <116325.patch.ef3912b34c27@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.patch.ef3912b34c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r593985557
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchPypi, lib }:

```suggestion
{ buildPythonPackage, fetchPypi, lib, pytestCheckHook }:
```

```
undefined variable 'pytestCheckHook' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/development/python-modules/packageurl-python/default.nix:12:19
```
