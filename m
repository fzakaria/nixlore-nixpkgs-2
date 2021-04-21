From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.qiling: init at 1.2.3
Date: Wed, 21 Apr 2021 00:25:25 +0000
Message-ID: <120006.rc617120028@nixpkgs.nixlore.dev>
In-Reply-To: <120006.patch.19fe713b7339@nixpkgs.nixlore.dev>
References: <120006@nixpkgs.nixlore.dev> <120006.patch.19fe713b7339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120006#discussion_r617120028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-registry/default.nix b/pkgs/development/python-modules/python-registry/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, enum-compat
> +, unicodecsv
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
