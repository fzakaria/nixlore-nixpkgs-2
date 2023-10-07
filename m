From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqids: init at 0.3.0
Date: Sat, 07 Oct 2023 01:56:39 +0000
Message-ID: <257352.rc1349434145@nixpkgs.nixlore.dev>
In-Reply-To: <257352.patch.6d4baca8df69@nixpkgs.nixlore.dev>
References: <257352@nixpkgs.nixlore.dev> <257352.patch.6d4baca8df69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257352#discussion_r1349434145
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqids/default.nix b/pkgs/development/python-modules/sqids/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, setuptools-scm
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sqids";
> +  version = "0.3.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
FYI: We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
