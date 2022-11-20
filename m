From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.executing: 0.8.2 -> 1.2.0
Date: Sun, 20 Nov 2022 18:40:22 +0000
Message-ID: <202076.rc1027334473@nixpkgs.nixlore.dev>
In-Reply-To: <202076.patch.a19c5eab67f9@nixpkgs.nixlore.dev>
References: <202076@nixpkgs.nixlore.dev> <202076.patch.a19c5eab67f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202076#discussion_r1027334473
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
> @@ -3,18 +3,20 @@
> [...]
> +, littleutils
>  }:
>  
>  buildPythonPackage rec {
>    pname = "executing";
> -  version = "0.8.2";
> +  version = "1.2.0";
>    format = "setuptools";

Would you mind updating this to `format = "pyproject";`?
