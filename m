From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:20:31 +0000
Message-ID: <89213.rc432884423@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.80803737ca5c@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.80803737ca5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884423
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

please attempt to sort these
