From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.1.0 -> 2.2.0
Date: Tue, 18 Jan 2022 08:18:59 +0000
Message-ID: <155222.rc786504382@nixpkgs.nixlore.dev>
In-Reply-To: <155222.rc785536352@nixpkgs.nixlore.dev>
References: <155222@nixpkgs.nixlore.dev> <155222.rc785536352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155222#discussion_r786504382
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -2,26 +2,32 @@
> [...]
>  , pythonOlder
> +, setuptools-scm
>  }:
>  
>  buildPythonPackage rec {
>    pname = "dnspython";
> -  version = "2.1.0";
> +  version = "2.2.0rc1";

I [asked](https://github.com/rthalley/dnspython/issues/742#issuecomment-1014892484) and we probably won't have to wait long.
