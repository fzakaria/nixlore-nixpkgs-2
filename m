From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.5.1 -> 1.6.1
Date: Sat, 05 Aug 2023 00:29:04 +0000
Message-ID: <247249.rc1284923424@nixpkgs.nixlore.dev>
In-Reply-To: <247249.patch.2311ba8e9117@nixpkgs.nixlore.dev>
References: <247249@nixpkgs.nixlore.dev> <247249.patch.2311ba8e9117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247249#discussion_r1284923424
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
> @@ -22,13 +23,14 @@
>  
>  buildPythonPackage rec {
>    pname = "cairocffi";
> -  version = "1.4.0";
> +  version = "1.6.1";
> +  format = "pyproject";
>  
>    disabled = pythonOlder "3.5";

This is now disabled for Python older than 3.7.
