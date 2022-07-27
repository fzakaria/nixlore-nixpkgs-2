From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Wed, 27 Jul 2022 21:42:48 +0000
Message-ID: <183086.rc931606094@nixpkgs.nixlore.dev>
In-Reply-To: <183086.patch.6412c5841ef6@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev> <183086.patch.6412c5841ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#discussion_r931606094
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dparse2/default.nix b/pkgs/development/python-modules/dparse2/default.nix
> @@ -29,14 +30,10 @@ buildPythonPackage rec {
> [...]
>  
>    checkInputs = [
> +    pipenv
>      pytestCheckHook
>    ];
>  
> -  disabledTestPaths = [
> -    # Requries pipenv

Everything seems to pass Just Fine without pipenv. I suspect this is an out of date comment.
