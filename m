From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-application: 3.0.3 -> 3.0.4
Date: Tue, 23 Aug 2022 13:19:22 +0000
Message-ID: <187995.rc952618167@nixpkgs.nixlore.dev>
In-Reply-To: <187995.patch.55edf1a08a4d@nixpkgs.nixlore.dev>
References: <187995@nixpkgs.nixlore.dev> <187995.patch.55edf1a08a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187995#discussion_r952618167
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -1,27 +1,18 @@
> -{ stdenv, lib, isPy3k, buildPythonPackage, fetchFromGitHub, fetchpatch, zope_interface, twisted }:
> +{ stdenv, lib, isPy3k, buildPythonPackage, fetchFromGitHub, zope_interface, twisted }:
>  
>  buildPythonPackage rec {
>    pname = "python3-application";
> -  version = "3.0.3";
> +  version = "3.0.4";

3.0.4 is not released.

```suggestion
  version = "unstable-20220729";
```
