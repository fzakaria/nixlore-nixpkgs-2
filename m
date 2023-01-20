From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastparquet: 0.8.1 -> 2022.12.0 and python3Packages.dask: 2022.10.2 -> 2023.1.0
Date: Fri, 20 Jan 2023 12:35:06 +0000
Message-ID: <211599.rc1082465267@nixpkgs.nixlore.dev>
In-Reply-To: <211599.patch.a821abf92424@nixpkgs.nixlore.dev>
References: <211599@nixpkgs.nixlore.dev> <211599.patch.a821abf92424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211599#discussion_r1082465267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -36,6 +39,14 @@ buildPythonPackage rec {
>      thrift
>    ];
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION="${version}";
> +
> +  nativeBuildInputs = [
> +    git

Do we really need git if we set the version already?
