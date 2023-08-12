From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.werkzeug: 2.2.3 -> 2.3.6
Date: Sat, 12 Aug 2023 14:48:46 +0000
Message-ID: <245145.rc1292335439@nixpkgs.nixlore.dev>
In-Reply-To: <245145.rc1287807605@nixpkgs.nixlore.dev>
References: <245145@nixpkgs.nixlore.dev> <245145.rc1287807605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245145#discussion_r1292335439
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
> @@ -15,17 +16,21 @@
> [...]
>      inherit version;
> -    hash = "sha256-LhzMlBfU2jWLnebxdOOsCUOR6h1PvvLWZ4ZdgZ39Cv4=";
> +    hash = "sha256-mMd03y+RsFVQB4iR3uXw6wy3l6Uix1eiRSuc7lsgIzA=";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools
> +  ];

fixed in [force-push](https://github.com/NixOS/nixpkgs/compare/77adbeb69e1da83bc8f87e05667345fbbc00aa77..c17fc82201157b2f00e5520052ac8de30062f78c)
