From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sat, 26 Sep 2020 19:01:49 +0000
Message-ID: <98866.rc495485508@nixpkgs.nixlore.dev>
In-Reply-To: <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev> <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#discussion_r495485508
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
> @@ -0,0 +1,38 @@
> +{ buildPythonPackage, fetchPypi, python, pytestrunner, gcc, glib, cffi
> +, python3Packages, pkgconfig, stdenv, vips, lib}:
> +
> +buildPythonPackage rec {
> +
> +  pname = "pyvips";
> +

```suggestion
```
