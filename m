From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mizani: add missing dependency
Date: Sat, 01 Jan 2022 21:40:48 +0000
Message-ID: <153096.rc777140956@nixpkgs.nixlore.dev>
In-Reply-To: <153096.patch.cb778e1f519a@nixpkgs.nixlore.dev>
References: <153096@nixpkgs.nixlore.dev> <153096.patch.cb778e1f519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153096#discussion_r777140956
X-GitHub-Login: samuela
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

Why is this required now? This wasn't necessary when I originally packaged it, and it doesn't look like `src` has changed.
