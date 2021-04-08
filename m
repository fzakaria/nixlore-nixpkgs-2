From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smartypants: fix src url
Date: Thu, 08 Apr 2021 09:27:48 +0000
Message-ID: <118795.rc609500395@nixpkgs.nixlore.dev>
In-Reply-To: <118795.patch.acc3b5ad9048@nixpkgs.nixlore.dev>
References: <118795@nixpkgs.nixlore.dev> <118795.patch.acc3b5ad9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118795#discussion_r609500395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smartypants/default.nix b/pkgs/development/python-modules/smartypants/default.nix
> @@ -9,10 +9,10 @@ buildPythonPackage rec {
>    pname = "smartypants";
>    disabled = isPyPy;
>  
> -  src = fetchhg {
> -    url = "https://bitbucket.org/livibetter/smartypants.py";
> +  src = fetchgit {

Please use fetchFromGitHub.
