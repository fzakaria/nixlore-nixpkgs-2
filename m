From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Wed, 27 Jan 2021 23:58:20 +0000
Message-ID: <100989.rc565724319@nixpkgs.nixlore.dev>
In-Reply-To: <100989.patch.04a96e3c8b92@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev> <100989.patch.04a96e3c8b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#discussion_r565724319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -1,47 +1,84 @@
> -{ lib, buildPythonPackage, fetchPypi, python, pythonOlder
> +
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder

```suggestion
{ stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder
```
