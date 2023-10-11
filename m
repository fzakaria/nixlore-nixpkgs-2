From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.texttable: 1.6.7 -> 1.7.0
Date: Wed, 11 Oct 2023 09:20:06 +0000
Message-ID: <260209.rc1354551725@nixpkgs.nixlore.dev>
In-Reply-To: <260209.patch.9589e4e1c441@nixpkgs.nixlore.dev>
References: <260209@nixpkgs.nixlore.dev> <260209.patch.9589e4e1c441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260209#discussion_r1354551725
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/texttable/default.nix b/pkgs/development/python-modules/texttable/default.nix
> @@ -1,20 +1,39 @@
> [...]
> +, pytestCheckHook
>  }:
>  
>  buildPythonPackage rec {
>    pname = "texttable";
> -  version = "1.6.7";
> +  version = "1.7.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
We have a new parameter for the format.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
