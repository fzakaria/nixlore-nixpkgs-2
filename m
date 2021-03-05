From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Fri, 05 Mar 2021 17:37:37 +0000
Message-ID: <114473.rc588509727@nixpkgs.nixlore.dev>
In-Reply-To: <114473.rc586398238@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.rc586398238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r588509727
X-GitHub-Login: fabaff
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

Sure
