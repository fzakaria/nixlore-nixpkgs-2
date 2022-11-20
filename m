From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Package.pygatt: fix cross compilation
Date: Sun, 20 Nov 2022 21:24:55 +0000
Message-ID: <200271.rc1027355780@nixpkgs.nixlore.dev>
In-Reply-To: <200271.rc1027337869@nixpkgs.nixlore.dev>
References: <200271@nixpkgs.nixlore.dev> <200271.rc1027337869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200271#discussion_r1027355780
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -29,9 +29,12 @@ buildPythonPackage rec {
> [...]
>  
> +  nativeBuildInputs = [
> +    nose
> +  ];
> +
>    checkInputs = [
>      mock
> -    nose

Thanks for your review. I am not a Python expert, so I do not know what has to be changed in `setup.py`.
