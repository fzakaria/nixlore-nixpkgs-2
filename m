From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit: init at 3.2.7, js2py: init at 0.71, pyjsparser: init at 2.7.1
Date: Fri, 06 Aug 2021 07:21:20 +0000
Message-ID: <132796.rc684006085@nixpkgs.nixlore.dev>
In-Reply-To: <132796.patch.a654228f62a7@nixpkgs.nixlore.dev>
References: <132796@nixpkgs.nixlore.dev> <132796.patch.a654228f62a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132796#discussion_r684006085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjsparser/default.nix b/pkgs/development/python-modules/pyjsparser/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +buildPythonPackage rec {

```suggestion
{ lib, buildPythonPackage, fetchPypi }:

buildPythonPackage rec {
```
