From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Thu, 07 Oct 2021 19:07:51 +0000
Message-ID: <140627.rc724457867@nixpkgs.nixlore.dev>
In-Reply-To: <140627.patch.c2d16dcfc98a@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.patch.c2d16dcfc98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r724457867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -22,6 +23,10 @@ buildPythonPackage rec {
>      sha256 = "EegoQ8qTrFGFYbCDsbAOE4Afg9haLjYdC0Cux/yvSk8=";
>    };
>  
> +  nativeBuildInputs = [

This should be checkInputs.
