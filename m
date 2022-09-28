From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.radio_beam: update to the latest upstream and fix depends
Date: Wed, 28 Sep 2022 22:55:47 +0000
Message-ID: <193223.rc982924974@nixpkgs.nixlore.dev>
In-Reply-To: <193223.patch.bf012b5f4875@nixpkgs.nixlore.dev>
References: <193223@nixpkgs.nixlore.dev> <193223.patch.bf012b5f4875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193223#discussion_r982924974
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-astropy-header/default.nix b/pkgs/development/python-modules/pytest-astropy-header/default.nix
> @@ -37,12 +33,7 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [
>      pytestCheckHook
> -    pytest-cov
>      numpy
> -    scipy
> -    h5py
> -    scikitimage
> -    astropy

These can be removed from the arguments now.
