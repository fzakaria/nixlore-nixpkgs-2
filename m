From: "zekestephens" <zekestephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-sonic: init at 0.7.7
Date: Thu, 01 Oct 2020 21:08:24 +0000
Message-ID: <99219.rc498514144@nixpkgs.nixlore.dev>
In-Reply-To: <99219.rc497966753@nixpkgs.nixlore.dev>
References: <99219@nixpkgs.nixlore.dev> <99219.rc497966753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99219#discussion_r498514144
X-GitHub-Login: zekestephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonic/default.nix b/pkgs/development/python-modules/pysonic/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder }:
> +
> +buildPythonPackage rec {
> +  pname = "py-sonic";
> +  version = "0.7.7";
> +  disabled = pythonOlder "3";

Thank you for the suggestion, implemented
