From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: 1.1 -> 1.2
Date: Fri, 09 Jul 2021 10:41:21 +0000
Message-ID: <111169.rc666854654@nixpkgs.nixlore.dev>
In-Reply-To: <111169.rc666596202@nixpkgs.nixlore.dev>
References: <111169@nixpkgs.nixlore.dev> <111169.rc666596202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111169#discussion_r666854654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dyncall/default.nix b/pkgs/development/libraries/dyncall/default.nix
> @@ -2,12 +2,12 @@
> [...]
>  
>    src = fetchurl {
> -    url = "https://www.dyncall.org/r1.1/dyncall-1.1.tar.gz";
> -    # https://www.dyncall.org/r1.1/SHA256
> -    sha256 = "cf97fa3f142db832ff34235caa4d69a7d5f16716573d446b2d95069126e88795";
> +    url = "https://www.dyncall.org/r1.2/dyncall-1.2.tar.gz";
> +    # https://www.dyncall.org/r1.2/SHA256
> +    sha256 = "sha256-6IFUwCQ0IVYHBPXHKUr73snpka+gYB1a3/UELqgYCNc=";

I don't really care about the sha format but way more about that the version number is not substituted. 

> Surprised this needs to go to staging, wonder what causes the mass rebuild?! haha

Some hickup, changed target branch.
