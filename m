From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afdko: 3.5.1 -> 3.6.0
Date: Wed, 23 Dec 2020 07:36:40 +0000
Message-ID: <107412.rc547757837@nixpkgs.nixlore.dev>
In-Reply-To: <107412.patch.5b3221744083@nixpkgs.nixlore.dev>
References: <107412@nixpkgs.nixlore.dev> <107412.patch.5b3221744083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107412#discussion_r547757837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -1,32 +1,22 @@
>  { stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder, python

```suggestion
{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, python
```
