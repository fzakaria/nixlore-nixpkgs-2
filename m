From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhomematic: 0.1.71 -> 0.1.72
Date: Mon, 15 Mar 2021 13:07:05 +0000
Message-ID: <116339.rc594317940@nixpkgs.nixlore.dev>
In-Reply-To: <116339.rc593987298@nixpkgs.nixlore.dev>
References: <116339@nixpkgs.nixlore.dev> <116339.rc593987298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116339#discussion_r594317940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhomematic/default.nix b/pkgs/development/python-modules/pyhomematic/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0z09bw2mlhg7n9jyqmcyir306wpxr5nw1qsp5ps2iaw1qnyz5s9n";
> +    sha256 = "sha256-odRBA7kEGNnIzeRpmhxnHVfRJGm+I6Rek7/ADfKO8Rs=";
>    };
>  
>    # PyPI tarball does not include tests/ directory

If not, please at least add a pythonImportsCheck.
