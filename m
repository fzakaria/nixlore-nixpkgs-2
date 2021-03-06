From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward: 1.0.2 -> 1.1.2
Date: Sat, 06 Mar 2021 20:04:55 +0000
Message-ID: <113953.rc588924796@nixpkgs.nixlore.dev>
In-Reply-To: <113953.patch.4e25873e92dc@nixpkgs.nixlore.dev>
References: <113953@nixpkgs.nixlore.dev> <113953.patch.4e25873e92dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113953#discussion_r588924796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
> @@ -25,6 +25,7 @@ buildPythonPackage rec {
>  
>    checkInputs = [ pytestCheckHook numba ];
>    dontUseSetuptoolsCheck = true;
> +  pytestFlagsArray = [ "--ignore=tests-cuda/" ];

```suggestion
  disabledTestPaths = [ "tests-cuda" ];
```
