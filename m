From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.markdown2: 2.4.8 -> 2.4.10
Date: Thu, 14 Sep 2023 01:05:01 +0000
Message-ID: <254936.rc1325219314@nixpkgs.nixlore.dev>
In-Reply-To: <254936.patch.898a9ba64db9@nixpkgs.nixlore.dev>
References: <254936@nixpkgs.nixlore.dev> <254936.patch.898a9ba64db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254936#discussion_r1325219314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
> @@ -3,18 +3,22 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "markdown2";
> -  version = "2.4.8";
> +  version = "2.4.10";
> +
> +  disable = pythonOlder "3.5";

```suggestion
  disabled = pythonOlder "3.5";
```
