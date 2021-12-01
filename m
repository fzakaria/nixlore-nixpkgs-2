From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastecdsa: 2.2.2 -> 2.2.3
Date: Wed, 01 Dec 2021 20:42:13 +0000
Message-ID: <148125.rc760555326@nixpkgs.nixlore.dev>
In-Reply-To: <148125.patch.5cc5450f786f@nixpkgs.nixlore.dev>
References: <148125@nixpkgs.nixlore.dev> <148125.patch.5cc5450f786f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148125#discussion_r760555326
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
> @@ -3,21 +3,28 @@
> [...]
>    format = "setuptools";
>  
> +  disabled = pythonOlder "3.6";
> +
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1eb6f3ac86ec483a10df62fcda1fb9a9d5d895a436871a8aa935dd20ccd82c6f";
> +    sha256 = "sha256-JpvbD2GLOPj2rsnSPSPbUYBGw87gGpVPpqpzIqGn248=";

I'd rather keep hex notation of the hash so it could be trivially checked on PyPI.
