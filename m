From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Thu, 26 Aug 2021 05:35:13 +0000
Message-ID: <130173.rc696304125@nixpkgs.nixlore.dev>
In-Reply-To: <130173.rc696170398@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev> <130173.rc696170398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173#discussion_r696304125
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -1,18 +1,31 @@
> [...]
> +, types-toml
> +, types-typed-ast
>  }:
>  buildPythonPackage rec {
>    pname = "mypy";
> -  version = "0.812";
> +  version = "0.910";
>    disabled = !isPy3k;

Done!
