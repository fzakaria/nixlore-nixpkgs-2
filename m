From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.llfuse: 1.3.6 -> 1.3.8, fix tests
Date: Mon, 07 Dec 2020 22:32:54 +0000
Message-ID: <106279.rc537883911@nixpkgs.nixlore.dev>
In-Reply-To: <106279.patch.e18ac58be9ca@nixpkgs.nixlore.dev>
References: <106279@nixpkgs.nixlore.dev> <106279.patch.e18ac58be9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106279#discussion_r537883911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -1,5 +1,5 @@
> -{ stdenv, fetchurl, fetchpatch, buildPythonPackage, pkgconfig, pytest_5, fuse, attr, which
> -, contextlib2, osxfuse
> +{ stdenv, fetchurl, fetchpatch, buildPythonPackage, pkgconfig, pytest, fuse, attr, which

no longer needed
```suggestion
{ stdenv, fetchpatch, buildPythonPackage, pkgconfig, pytest, fuse, attr, which
```
