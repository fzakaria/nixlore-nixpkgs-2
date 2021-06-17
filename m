From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.numpy: enable tests on pypy
Date: Thu, 17 Jun 2021 00:50:41 +0000
Message-ID: <127071.rc653148536@nixpkgs.nixlore.dev>
In-Reply-To: <127071.patch.c4d866ad8793@nixpkgs.nixlore.dev>
References: <127071@nixpkgs.nixlore.dev> <127071.patch.c4d866ad8793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127071#discussion_r653148536
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -75,8 +75,6 @@ in buildPythonPackage rec {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = !isPyPy; # numpy 1.16+ hits a bug in pypy's ctypes, using either numpy or pypy HEAD fixes this (https://github.com/numpy/numpy/issues/13807)

Bug was closed in 2019, building with pypy caused no problems.
