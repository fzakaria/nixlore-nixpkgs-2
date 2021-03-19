From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.setuptools-rust: 0.11.6 -> 0.12.1
Date: Fri, 19 Mar 2021 23:26:01 +0000
Message-ID: <116954.rc598020287@nixpkgs.nixlore.dev>
In-Reply-To: <116954.patch.807f70aff686@nixpkgs.nixlore.dev>
References: <116954@nixpkgs.nixlore.dev> <116954.patch.807f70aff686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116954#discussion_r598020287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonPackage rec {
>    pname = "setuptools-rust";
> -  version = "0.11.6";
> +  version = "0.12.1";
>    disabled = isPy27;

> Bump minimum Python version to Python 3.6.

Not sure if we should set it to disabled for python < 3.6.
