From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.pycairo: init at 1.18.2
Date: Sun, 11 Apr 2021 22:03:34 +0000
Message-ID: <119185.rc611252052@nixpkgs.nixlore.dev>
In-Reply-To: <119185.patch.e5eb701c6e15@nixpkgs.nixlore.dev>
References: <119185@nixpkgs.nixlore.dev> <119185.patch.e5eb701c6e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119185#discussion_r611252052
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
> @@ -37,7 +40,7 @@ buildPythonPackage rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dpython=${if isPy3k then "python3" else "python"}"
> +    "-Dpython=${python.interpreter}"
>    ];
>  
>    meta = with lib; {

remove python 2 from description
