From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 29 Jun 2023 12:32:23 +0000
Message-ID: <239969.rc1246556392@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1246522540@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1246522540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1246556392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
> @@ -24,12 +24,12 @@ let
>  
>  in buildPythonPackage rec {
>    pname = "cython";
> -  version = "0.29.34";
> +  version = "0.29.35";

> https://github.com/cython/cython/compare/0.29.34...0.29.35

Why do you quote the changelog? I mentioned it in the commit message.
