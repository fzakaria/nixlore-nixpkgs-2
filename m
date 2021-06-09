From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.mypy-boto3-builder: 4.12.0 -> 4.14.1
Date: Wed, 09 Jun 2021 21:33:08 +0000
Message-ID: <126162.rc648700038@nixpkgs.nixlore.dev>
In-Reply-To: <126162.rc648204853@nixpkgs.nixlore.dev>
References: <126162@nixpkgs.nixlore.dev> <126162.rc648204853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126162#discussion_r648700038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -1,64 +1,74 @@
> [...]
> -, itemloaders
>  }:
> 
>  buildPythonPackage rec {
> -  version = "2.4.1";
> -  pname = "Scrapy";
> +  pname = "scrapy";
> +  # 2.5.0 require h2<4

Seems to work if combined with another patch.
