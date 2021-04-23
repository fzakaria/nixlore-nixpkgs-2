From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Fri, 23 Apr 2021 01:19:14 +0000
Message-ID: <119892.rc618859979@nixpkgs.nixlore.dev>
In-Reply-To: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r618859979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, pytestCheckHook
> +, pytest-cov
> +, pytest-vcr
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deezer-python";
> +  version = "2.2.2";

```suggestion
  version = "2.2.2";
  disabled = pythonOlder "3.6";
  format = "pyproject";
```
