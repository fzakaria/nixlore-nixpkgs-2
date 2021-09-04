From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastjet: 3.3.4 -> 3.4.0
Date: Sat, 04 Sep 2021 10:34:39 +0000
Message-ID: <136359.rc702267764@nixpkgs.nixlore.dev>
In-Reply-To: <136359.patch.76f507357347@nixpkgs.nixlore.dev>
References: <136359@nixpkgs.nixlore.dev> <136359.patch.76f507357347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136359#discussion_r702267764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastjet/default.nix b/pkgs/development/libraries/physics/fastjet/default.nix
> @@ -2,11 +2,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://fastjet.fr/repo/fastjet-${version}.tar.gz";
> -    sha256 = "00zwvmnp2j79z95n9lgnq67q02bqfgirqla8j9y6jd8k3r052as3";
> +    hash = "sha256-7gfIdHyOrYbYjeSp5OjR6efXYUlz9WMbqCl/egJHi5E=";
>    };
>  
>    buildInputs = [ python2 ];

Can we switch to python3?
