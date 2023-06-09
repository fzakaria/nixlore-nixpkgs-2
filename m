From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Fri, 09 Jun 2023 09:10:01 +0000
Message-ID: <235466.rc1224050066@nixpkgs.nixlore.dev>
In-Reply-To: <235466.rc1222824027@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev> <235466.rc1222824027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#discussion_r1224050066
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -1,41 +1,28 @@
> [...]
> -    )
> -    common.submodules)) + ''
> -    cd cli
> -  '';
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/33/c5/c236d76a2b7501355e4957440b15aeb6c375b58bd1adb6ed5af16585cad1/semgrep-1.24.1-cp37.cp38.cp39.py37.py38.py39-none-any.whl";
> +    hash = "sha256-qpBchqKJBJcg3uHLuTnF3y9yzAb5yKI2Vm927WgzQQI=";
> +  };

Looks like it is the same as `python` here

https://github.com/BlackArch/blackarch/blob/master/packages/semgrep/PKGBUILD#L23
