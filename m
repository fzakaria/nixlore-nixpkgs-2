From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonModules.Nuitka: 0.6.8.4 -> 0.6.14.5
Date: Wed, 28 Apr 2021 21:13:22 +0000
Message-ID: <120843.rc622559347@nixpkgs.nixlore.dev>
In-Reply-To: <120843.rc621636213@nixpkgs.nixlore.dev>
References: <120843@nixpkgs.nixlore.dev> <120843.rc621636213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120843#discussion_r622559347
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
> @@ -5,24 +5,23 @@
> [...]
> -in buildPythonPackage rec {
> -  version = "0.6.8.4";
> +buildPythonPackage rec {
> +  version = "0.6.14.5";
>    pname = "Nuitka";
>  
>    # Latest version is not yet on PyPi
>    src = fetchurl {

Done.
