From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.blinkpy: use pyproject
Date: Sun, 22 Oct 2023 18:14:42 +0000
Message-ID: <258676.rc1367947972@nixpkgs.nixlore.dev>
In-Reply-To: <258676.patch.2cf2e55e8e03@nixpkgs.nixlore.dev>
References: <258676@nixpkgs.nixlore.dev> <258676.patch.2cf2e55e8e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258676#discussion_r1367947972
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkpy/default.nix b/pkgs/development/python-modules/blinkpy/default.nix
> @@ -6,16 +6,17 @@
> [...]
> +, wheel
>  }:
>  
>  buildPythonPackage rec {
>    pname = "blinkpy";
>    version = "0.22.0";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
