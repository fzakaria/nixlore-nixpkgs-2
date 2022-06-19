From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.splinter: 0.17.0 -> 0.18.0
Date: Sun, 19 Jun 2022 15:56:48 +0000
Message-ID: <177238.rc901126689@nixpkgs.nixlore.dev>
In-Reply-To: <177238.patch.9a578a2c083b@nixpkgs.nixlore.dev>
References: <177238@nixpkgs.nixlore.dev> <177238.patch.9a578a2c083b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177238#discussion_r901126689
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splinter/default.nix b/pkgs/development/python-modules/splinter/default.nix
> @@ -24,21 +33,28 @@ buildPythonPackage rec {
> [...]
> +    zope-testbrowser
>    ];
>  
>    disabledTestPaths = [
>      "samples"
> -    "tests/test_djangoclient.py"
> -    "tests/test_flaskclient.py"
> +    "tests/test_async_finder.py"

Would be nice to include some reasoning for disabling all these else it just looks like we're disabling anything that fails.
