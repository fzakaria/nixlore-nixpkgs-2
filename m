From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mizani: add missing dependency
Date: Sun, 02 Jan 2022 20:19:56 +0000
Message-ID: <153096.rc777250096@nixpkgs.nixlore.dev>
In-Reply-To: <153096.rc777140956@nixpkgs.nixlore.dev>
References: <153096@nixpkgs.nixlore.dev> <153096.rc777140956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153096#discussion_r777250096
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -1,15 +1,20 @@
> [...]
> +, pythonOlder
> +, scipy
>  }:
>  
>  buildPythonPackage rec {
>    pname = "mizani";
>    version = "0.7.3";
> +  format = "setuptools";

The way how Python packages are build will change in the near future. For now it's more of a "marker" and I add them when I have to edit the files.
