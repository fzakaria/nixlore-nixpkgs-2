From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Mon, 04 Oct 2021 23:20:32 +0000
Message-ID: <137069.rc721780947@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc719474570@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc719474570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r721780947
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clang/common.nix b/pkgs/development/python-modules/clang/common.nix
> @@ -14,12 +13,13 @@ buildPythonPackage rec {
>      inherit pname sha256 version;
>    };
>  
> -  checkInputs = [ nose ];
> +  # The pypi distribution does not have any tests.

There is no convenient GitHub repo for this package to fetch from unfortunately.
