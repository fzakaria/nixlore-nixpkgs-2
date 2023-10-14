From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imgtool: init at 1.10.0
Date: Sat, 14 Oct 2023 03:04:08 +0000
Message-ID: <258858.rc1359081613@nixpkgs.nixlore.dev>
In-Reply-To: <258858.patch.8a8899aebec0@nixpkgs.nixlore.dev>
References: <258858@nixpkgs.nixlore.dev> <258858.patch.8a8899aebec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258858#discussion_r1359081613
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, cryptography
> +, intelhex
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "imgtool";
> +  version = "1.10.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
We have a new parameter for the format.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
