From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.py-nextbusnext: 0.1.5 -> 1.0.0
Date: Fri, 29 Sep 2023 12:55:01 +0000
Message-ID: <257992.rc1341330178@nixpkgs.nixlore.dev>
In-Reply-To: <257992.patch.cc1bc258ceab@nixpkgs.nixlore.dev>
References: <257992@nixpkgs.nixlore.dev> <257992.patch.cc1bc258ceab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257992#discussion_r1341330178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-nextbusnext/default.nix b/pkgs/development/python-modules/py-nextbusnext/default.nix
> @@ -2,31 +2,35 @@
> [...]
>  
> -  pythonImportsCheck = [ "py_nextbus" ];
> +  pythonImportsCheck = [
> +    "py_nextbus"
> +  ];
>  
> -  meta = {
> +  meta = with lib; {

Why do you make these random changes against the maintainer's will?
