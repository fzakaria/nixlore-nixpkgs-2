From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.brotlicffi: fix for python < 3.6 the same way the upstream does
Date: Sun, 31 Oct 2021 00:47:00 +0000
Message-ID: <143758.rc739741589@nixpkgs.nixlore.dev>
In-Reply-To: <143758.rc739726206@nixpkgs.nixlore.dev>
References: <143758@nixpkgs.nixlore.dev> <143758.rc739726206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143758#discussion_r739741589
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
> @@ -4,12 +4,12 @@
> [...]
>  , brotli
> +, enum34
>  }:
>  
>  buildPythonPackage rec {
>    pname = "brotlicffi";
>    version = "1.0.9.2";
> -  disabled = pythonOlder "3.6";

I'm not so sure that we care about python < 3.6 either. 3.5 is already EOL for over a year.
