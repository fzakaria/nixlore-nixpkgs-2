From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Wed, 03 Mar 2021 23:33:41 +0000
Message-ID: <114473.rc586882169@nixpkgs.nixlore.dev>
In-Reply-To: <114473.rc586398238@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.rc586398238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r586882169
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -8,37 +9,43 @@
> [...]
> -, libcxx ? null
> +, libcxx
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pandas";
> -  version = "1.1.5";
> +  version = "1.2.2";

@fabaff As this is blocking staging-next, can you prioritize updating this?
