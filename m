From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Fri, 08 Oct 2021 05:57:58 +0000
Message-ID: <138849.rc724721534@nixpkgs.nixlore.dev>
In-Reply-To: <138849.rc724467042@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.rc724467042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r724721534
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cookiecutter
> +    pluggy
> +    pyyaml
> +    selinux-python
> +    subprocess-tee
> +  ];
> +
> +  nativeBuildInputs = [

This is pure bikeshedding: the package is not building currently, so pointing out these sort of stylistic changes is completely unhelpful.
