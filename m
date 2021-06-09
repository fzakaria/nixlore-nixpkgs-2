From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.mypy-boto3-builder: 4.12.0 -> 4.14.1
Date: Wed, 09 Jun 2021 11:18:11 +0000
Message-ID: <126162.rc648204853@nixpkgs.nixlore.dev>
In-Reply-To: <126162.patch.8d022afa239d@nixpkgs.nixlore.dev>
References: <126162@nixpkgs.nixlore.dev> <126162.patch.8d022afa239d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126162#discussion_r648204853
X-GitHub-Login: marsam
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

Would you mind checking whether we can apply https://github.com/scrapy/scrapy/commit/c5b1ee810167266fcd259f263dbfc0fe0204761a?
