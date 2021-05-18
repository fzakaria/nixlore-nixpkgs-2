From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vdirsyncer: fix build with python 3.9
Date: Tue, 18 May 2021 08:54:29 +0000
Message-ID: <123455.rc634180982@nixpkgs.nixlore.dev>
In-Reply-To: <123455.patch.1a1ae37287ea@nixpkgs.nixlore.dev>
References: <123455@nixpkgs.nixlore.dev> <123455.patch.1a1ae37287ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123455#discussion_r634180982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -47,6 +47,9 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py --replace "click>=5.0,<6.0" "click"
> +
> +    # https://github.com/pimutils/vdirsyncer/commit/7577fa21177442aacc2d86640ef28cebf1c4aaef

Please fetchpatch the commit.
