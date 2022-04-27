From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python39Packages.nest-asyncio: 1.5.4 -> 1.5.5
Date: Wed, 27 Apr 2022 17:10:21 +0000
Message-ID: <170517.rc860048299@nixpkgs.nixlore.dev>
In-Reply-To: <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev> <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517#discussion_r860048299
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
> @@ -19,13 +22,22 @@ buildPythonPackage rec {
>      sha256 = "046n43v7161w7najzlbi0443q60436xv24nh1mv23yw6psqqhx5i";
>    };
>  
> -  propagatedBuildInputs = [ einops jax ];
> +  propagatedBuildInputs = [
> +    einops
> +    jax
> +  ];

no change here please leave as is
