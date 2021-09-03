From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.zc_buildout: 2.13.4 -> 3.0.0b2
Date: Fri, 03 Sep 2021 23:24:48 +0000
Message-ID: <136491.rc702197468@nixpkgs.nixlore.dev>
In-Reply-To: <136491.rc702193301@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev> <136491.rc702193301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491#discussion_r702197468
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildout/default.nix b/pkgs/development/python-modules/buildout/default.nix
> @@ -1,18 +1,43 @@
> -{ lib, buildPythonPackage, fetchPypi }:
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, setuptools, pip, wheel
> +, zope_testing, manuel/*, bobo*/, zdaemon

Removed.
