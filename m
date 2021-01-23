From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest_xdist: 2.1.0 -> 2.2.0
Date: Sat, 23 Jan 2021 15:08:30 +0000
Message-ID: <110601.rc563163133@nixpkgs.nixlore.dev>
In-Reply-To: <110601.patch.3d19493fa572@nixpkgs.nixlore.dev>
References: <110601@nixpkgs.nixlore.dev> <110601.patch.3d19493fa572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110601#discussion_r563163133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -1,28 +1,29 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0wh6pn66nncfs6ay0n863bgyriwsgppn8flx5l7551j1lbqkinc2";
> +    sha256 = "1d8edbb1a45e8e1f8e44b1260583107fc23f8bc8da6d18cb331ff61d41258ecf";
>    };
>  
> -  nativeBuildInputs = [ setuptools_scm pytest_6 ];

Same here: Should `pytest` be aded to `buildInputs`?
