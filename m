From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.scikit-optimize: 0.6 -> 0.8.1
Date: Tue, 15 Sep 2020 06:31:53 +0000
Message-ID: <97990.rc488418204@nixpkgs.nixlore.dev>
In-Reply-To: <97990.rc488361401@nixpkgs.nixlore.dev>
References: <97990@nixpkgs.nixlore.dev> <97990.rc488361401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97990#discussion_r488418204
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
> @@ -1,25 +1,28 @@
> [...]
>  , pytest
> +, pytestCheckHook
>  }:
>  
>  buildPythonPackage rec {
>    pname = "scikit-optimize";
> -  version = "0.6";
> +  version = "0.8.1";

Thx. Fixed!
