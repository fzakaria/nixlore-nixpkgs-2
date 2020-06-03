From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Wed, 03 Jun 2020 18:50:46 +0000
Message-ID: <89213.rc434782665@nixpkgs.nixlore.dev>
In-Reply-To: <89213.rc432884423@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.rc432884423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r434782665
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7405,6 +7405,25 @@ in {
> [...]
> +
> +  pyensembl = callPackage ../development/python-modules/pyensembl { };
> +
> +  gffutils = callPackage ../development/python-modules/gffutils { };
> +
> +  scikit-plot = callPackage ../development/python-modules/scikit-plot { };
> +
> +  pybedtools = callPackage ../development/python-modules/pybedtools { };

it has been evolving over time... some people grouped similar packages, some people just dropped them anywhere. At the very least, random listings should be avoided
