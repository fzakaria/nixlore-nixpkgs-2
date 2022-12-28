From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: Use improved user search
Date: Wed, 28 Dec 2022 15:49:30 +0000
Message-ID: <207283.rc1058436592@nixpkgs.nixlore.dev>
In-Reply-To: <207283.patch.bbbb7a79cd05@nixpkgs.nixlore.dev>
References: <207283@nixpkgs.nixlore.dev> <207283.patch.bbbb7a79cd05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207283#discussion_r1058436592
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicu/default.nix b/pkgs/development/python-modules/pyicu/default.nix
> @@ -7,8 +7,9 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "PyICU";
> +  pname = "pyicu";

It looks like this line needs to stay `PyICU` or the `fetchPypi` below should be changed to hardcode `PyICU`, since that is the casing on PyPI and the fetcher currently fails with the all-lowercase name
