From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{sseclient-py,python-nest}: init
Date: Fri, 02 Oct 2020 21:17:44 +0000
Message-ID: <98641.rc499054446@nixpkgs.nixlore.dev>
In-Reply-To: <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
References: <98641@nixpkgs.nixlore.dev> <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98641#discussion_r499054446
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nest/default.nix b/pkgs/development/python-modules/python-nest/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPythonPackage, fetchFromGitHub, lib, python, python-dateutil, requests
> +, six, sseclient-py }:
> +
> +buildPythonPackage rec {
> +  pname = "python-nest";
> +  version = "4.1.0";
> +
> +  # pypi does not contain tests, using github sources instead

This comment does not really make sense when there are no tests at all. In which case we can fetch this package from pypi.
