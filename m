From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] dvc: 2.17.0 -> 2.43.1
Date: Sun, 29 Jan 2023 05:56:17 +0000
Message-ID: <213038.rc1089872732@nixpkgs.nixlore.dev>
In-Reply-To: <213038.rc1089759595@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev> <213038.rc1089759595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038#discussion_r1089872732
X-GitHub-Login: ryanswrt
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

DVC is /very/ sensitive to its package versions, relaxing constraints have broken things for alternative backends multiple times. Please consider including the exact versions they specify as much as possible.
