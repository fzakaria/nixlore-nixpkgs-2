From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nose-timer: 1.0.0 -> 1.0.1, python3Packages.parameterized: 0.7.5 -> 0.8.1
Date: Tue, 09 Mar 2021 22:49:50 +0000
Message-ID: <115524.rc590793938@nixpkgs.nixlore.dev>
In-Reply-To: <115524.patch.f92cbf356793@nixpkgs.nixlore.dev>
References: <115524@nixpkgs.nixlore.dev> <115524.patch.f92cbf356793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115524#discussion_r590793938
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parameterized/default.nix b/pkgs/development/python-modules/parameterized/default.nix
> @@ -1,27 +1,37 @@
> [...]
>  
> +  pythonImportsCheck = [ "parameterized" ];
> +
>    meta = with lib; {
>      description = "Parameterized testing with any Python test framework";
> -    homepage = "https://pypi.python.org/pypi/parameterized";
> +    homepage = "https://github.com/wolever/parameterized";
>      license = licenses.bsd3;

https://github.com/wolever/parameterized/blob/master/LICENSE.txt

Looks like BSD2.
