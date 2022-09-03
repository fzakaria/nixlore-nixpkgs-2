From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hickle: 4.0.4 -> 5.0.2; unbreak
Date: Sat, 03 Sep 2022 07:44:21 +0000
Message-ID: <189209.rc962119367@nixpkgs.nixlore.dev>
In-Reply-To: <189209.rc962119363@nixpkgs.nixlore.dev>
References: <189209@nixpkgs.nixlore.dev> <189209.rc962119363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189209#discussion_r962119367
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
> @@ -19,31 +18,23 @@
> [...]
> -  '';
> -
>    propagatedBuildInputs = [ h5py numpy dill ];
> 
> -  doCheck = false; # incompatible with latest astropy
>    checkInputs = [
> -    pytest pytest-cov pytest-runner coveralls scipy pandas astropy twine check-manifest codecov
> +    pytestCheckHook pytest-cov coveralls scipy pandas astropy twine check-manifest codecov

@SuperSandro2000
