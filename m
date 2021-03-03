From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Wed, 03 Mar 2021 23:51:27 +0000
Message-ID: <114501.rc586898421@nixpkgs.nixlore.dev>
In-Reply-To: <114501.rc584092362@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.rc584092362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r586898421
X-GitHub-Login: SuperSandro2000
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

Its just pythonOlder. Can't remember the names.
