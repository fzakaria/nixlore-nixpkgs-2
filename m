From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 30 Sep 2021 14:56:38 +0000
Message-ID: <137069.rc719493175@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc719474570@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc719474570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r719493175
X-GitHub-Login: SuperSandro2000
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

Also the comment is not required. It is very standard to do this, so much standard that there are no questions asked in review if you fetch from GitHub/etc instead of pypi.
