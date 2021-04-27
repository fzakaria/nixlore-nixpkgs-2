From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dask*: various improvements
Date: Tue, 27 Apr 2021 16:23:54 +0000
Message-ID: <120318.rc621383574@nixpkgs.nixlore.dev>
In-Reply-To: <120318.patch.acffa671a949@nixpkgs.nixlore.dev>
References: <120318@nixpkgs.nixlore.dev> <120318.patch.acffa671a949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120318#discussion_r621383574
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -77,14 +77,6 @@ buildPythonPackage rec {
>      "-m 'not network'"
>    ];
>  
> -  disabledTests = [
> -    "test_annotation_pack_unpack"
> -    "test_annotations_blockwise_unpack"

These two tests are fine to delete.
