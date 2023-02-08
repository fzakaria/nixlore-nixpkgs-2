From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 01:55:53 +0000
Message-ID: <215228.rc1099550016@nixpkgs.nixlore.dev>
In-Reply-To: <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1099550016
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachew/default.nix b/pkgs/development/python-modules/cachew/default.nix
> @@ -0,0 +1,25 @@
> +{ buildPythonPackage, fetchPypi, lib, appdirs, sqlalchemy, setuptools-scm }:
> +
> +buildPythonPackage rec {
> +  pname = "cachew";
> +  version = "0.11.0";

```suggestion
  version = "0.11.0";
  format = "setuptools";
```

We set an explicit format for python packages. This package uses a `setup.py`, so it is `setuptools`.
