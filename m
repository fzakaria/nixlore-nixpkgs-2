From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 00:29:19 +0000
Message-ID: <238378.rc1257585948@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1257585948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hfst-python/default.nix b/pkgs/development/python-modules/hfst-python/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, hfst
> +, icu
> +, swig
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage {

```suggestion
{ lib
, buildPythonPackage
, hfst
, icu
, swig
}:

buildPythonPackage {
```
