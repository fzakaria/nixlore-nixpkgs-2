From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] dvc: 2.17.0 -> 2.43.1
Date: Sat, 28 Jan 2023 16:33:53 +0000
Message-ID: <213038.rc1089771961@nixpkgs.nixlore.dev>
In-Reply-To: <213038.rc1089759595@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev> <213038.rc1089759595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038#discussion_r1089771961
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +, setuptools-scm
>  , tabulate
>  }:
>  
>  buildPythonPackage rec {
>    pname = "dvclive";
> -  version = "1.3.0";
> +  version = "1.2.2";

Oops, careless on my part. Internalized it as 1.2.2 -> 1.3.0 despite clearly doing the opposite :suspect: The `setuptools-scm` change is still required to provide the right version information though.
