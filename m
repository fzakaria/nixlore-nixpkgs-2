From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Mon, 15 Aug 2022 09:31:05 +0000
Message-ID: <186703.rc945564756@nixpkgs.nixlore.dev>
In-Reply-To: <186703.patch.e66376b18a9e@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev> <186703.patch.e66376b18a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r945564756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclassic/default.nix b/pkgs/development/python-modules/nbclassic/default.nix
> @@ -14,23 +14,13 @@ buildPythonPackage rec {
>    version = "0.4.3";
>    disabled = pythonOlder "3.6";
>  
> -  # tests only on github

Are the tests now on pypi?
