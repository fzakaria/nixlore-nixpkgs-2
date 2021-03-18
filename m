From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bleak: 0.10.0 -> 0.11.0
Date: Thu, 18 Mar 2021 14:12:45 +0000
Message-ID: <116731.rc596909414@nixpkgs.nixlore.dev>
In-Reply-To: <116731.patch.d94723cea3d8@nixpkgs.nixlore.dev>
References: <116731@nixpkgs.nixlore.dev> <116731.patch.d94723cea3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116731#discussion_r596909414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
> @@ -1,14 +1,16 @@
> -{ lib, buildPythonPackage, isPy3k, fetchPypi, bluez, txdbus, pytest, pytestcov }:
> +{ lib, buildPythonPackage, isPy3k, fetchPypi
> +, bluez, dbus-next, pytestCheckHook, pytestcov

```suggestion
, bluez, dbus-next, pytestCheckHook, pytest-cov
```
