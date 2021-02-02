From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: 1.19.4 -> 1.20.1
Date: Tue, 02 Feb 2021 18:14:07 +0000
Message-ID: <111671.rc568824335@nixpkgs.nixlore.dev>
In-Reply-To: <111671.patch.f01249911465@nixpkgs.nixlore.dev>
References: <111671@nixpkgs.nixlore.dev> <111671.patch.f01249911465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111671#discussion_r568824335
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -40,25 +41,20 @@ let
>    };
>  in buildPythonPackage rec {
>    pname = "numpy";
> -  version = "1.19.4";
> +  version = "1.20.0";
>    format = "pyproject.toml";
> +  disabled = pythonOlder "3.7";

Should we keep an old version around for Python 2.7?
