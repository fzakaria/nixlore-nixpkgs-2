From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.scikit-optimize: 0.6 -> 0.8.1
Date: Mon, 14 Sep 2020 21:51:12 +0000
Message-ID: <97990.rc488240304@nixpkgs.nixlore.dev>
In-Reply-To: <97990.patch.400a63ee5a67@nixpkgs.nixlore.dev>
References: <97990@nixpkgs.nixlore.dev> <97990.patch.400a63ee5a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97990#discussion_r488240304
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
> @@ -28,13 +31,9 @@ buildPythonPackage rec {
>  
>    checkInputs = [
>      pytest

`pytest` is implicit in `pytestCheckHook`, you can remove it from here.
