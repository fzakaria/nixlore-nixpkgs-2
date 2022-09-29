From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.radio_beam: update to the latest upstream and fix depends
Date: Thu, 29 Sep 2022 14:51:00 +0000
Message-ID: <193223.rc983651698@nixpkgs.nixlore.dev>
In-Reply-To: <193223.rc982924974@nixpkgs.nixlore.dev>
References: <193223@nixpkgs.nixlore.dev> <193223.rc982924974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193223#discussion_r983651698
X-GitHub-Login: smaret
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

You're right. Fixed with bf012b5.
