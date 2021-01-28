From: "ishiy1993" <ishiy1993@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chainer: 6.5.0 -> 7.7.0
Date: Thu, 28 Jan 2021 16:33:40 +0000
Message-ID: <111021.rc566235413@nixpkgs.nixlore.dev>
In-Reply-To: <111021.rc566222631@nixpkgs.nixlore.dev>
References: <111021@nixpkgs.nixlore.dev> <111021.rc566222631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111021#discussion_r566235413
X-GitHub-Login: ishiy1993
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
> @@ -35,7 +30,7 @@ buildPythonPackage rec {
>  
>    # avoid gpu tests
>    checkPhase = ''
> -    pytest tests/chainer_tests/utils_tests -k 'not gpu and not cupy'
> +    pytest tests/chainer_tests/utils_tests -k 'not gpu and not cupy and not ideep'

I fix it. https://github.com/NixOS/nixpkgs/pull/111021/commits/c355637b4f182379eb9ffa3d9c492d3fb0b2dd74
