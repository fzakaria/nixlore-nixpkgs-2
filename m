From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 08:17:15 +0000
Message-ID: <133578.rc687491559@nixpkgs.nixlore.dev>
In-Reply-To: <133578@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#discussion_r687491559
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-chess/default.nix b/pkgs/development/python-modules/python-chess/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-chess";

The package name should match the [name](https://github.com/niklasf/python-chess/blob/master/setup.py#L78). It helps if people are checking [PyPI](https://pypi.org/project/chess/) for details.

```suggestion
  pname = "chess";
```
