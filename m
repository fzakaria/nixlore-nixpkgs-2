From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zeep: expose optionals and clean up
Date: Fri, 04 Aug 2023 18:14:19 +0000
Message-ID: <247150.rc1284716953@nixpkgs.nixlore.dev>
In-Reply-To: <247150.patch.23aeaac3d4fb@nixpkgs.nixlore.dev>
References: <247150@nixpkgs.nixlore.dev> <247150.patch.23aeaac3d4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247150#discussion_r1284716953
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
> @@ -29,6 +27,7 @@
>  buildPythonPackage rec {
>    pname = "zeep";
>    version = "4.2.1";
> +  format = "setuptools";

From the source code, it looks like it uses pyproject.toml already to declare its build system.
