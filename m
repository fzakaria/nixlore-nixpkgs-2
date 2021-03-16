From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Tue, 16 Mar 2021 07:58:25 +0000
Message-ID: <116429.rc594933505@nixpkgs.nixlore.dev>
In-Reply-To: <116429.patch.f3d3da608381@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev> <116429.patch.f3d3da608381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#discussion_r594933505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
> @@ -40,13 +42,10 @@ in with python.pkgs; buildPythonPackage rec {
> [...]
> +    sha256 = "sha256-rgb/xFYvZ44JUGw+RYfJVfg6stE/y/YjY6XSwO32Qkc=";
>    };
>  
> -  checkInputs = [
> -    pytest
> -    selenium
> -  ];
> +  checkInputs = [ pytest selenium ];

```suggestion
  checkInputs = [ pytestCheckHook selenium ];
```
