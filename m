From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: fix cross-compiling across word-sizes
Date: Sat, 12 Nov 2022 16:37:07 +0000
Message-ID: <200772.rc1020780922@nixpkgs.nixlore.dev>
In-Reply-To: <200772.rc1020779071@nixpkgs.nixlore.dev>
References: <200772@nixpkgs.nixlore.dev> <200772.rc1020779071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200772#discussion_r1020780922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -37,7 +37,11 @@ buildPythonPackage rec {
>      "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
>      "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
>      "-DBUILD_TESTING=on"

For the update see https://github.com/NixOS/nixpkgs/pull/200338
