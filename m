From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyHS100: init at 0.3.5.1
Date: Sun, 02 Aug 2020 01:56:43 +0000
Message-ID: <94483.rc464019893@nixpkgs.nixlore.dev>
In-Reply-To: <94483.rc464019697@nixpkgs.nixlore.dev>
References: <94483@nixpkgs.nixlore.dev> <94483.rc464019697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94483#discussion_r464019893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-datetime/default.nix b/pkgs/development/python-modules/click-datetime/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, click }:
> +
> +buildPythonPackage rec {
> +  pname = "click-datetime";
> +  version = "0.2";

This is a bit of a mess. The version up on pypi is 0.2, the git tag is 0.2.0. So I went with the pypi version instead since that is what other packages would reference.

https://pypi.org/project/click-datetime/
