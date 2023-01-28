From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] dvc: 2.17.0 -> 2.43.1
Date: Sat, 28 Jan 2023 15:54:36 +0000
Message-ID: <213038.rc1089759595@nixpkgs.nixlore.dev>
In-Reply-To: <213038.patch.b4899e503675@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev> <213038.patch.b4899e503675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038#discussion_r1089759595
X-GitHub-Login: fabaff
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

Instead of downgrading the module the constraint of the consumer should be relaxed.
