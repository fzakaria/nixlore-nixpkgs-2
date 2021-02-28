From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Sun, 28 Feb 2021 20:02:02 +0000
Message-ID: <114501.rc584352397@nixpkgs.nixlore.dev>
In-Reply-To: <114501.rc584092362@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.rc584092362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r584352397
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -9,15 +9,19 @@
> [...]
> +, psutil
> +, openssh
>  }:
>  
>  buildPythonPackage rec {
>    name = "sfepy_${version}";
> -  version = "2019.4";
> +  version = "2020.4";

Done. Using `pythonAtLeast` as I can't see where `pythonOlderThan` is  ever used in Nixpkgs.
