From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.cliff: 4.2.0 -> 4.3.0
Date: Wed, 05 Jul 2023 20:54:16 +0000
Message-ID: <241637.rc1253636312@nixpkgs.nixlore.dev>
In-Reply-To: <241637.rc1253000212@nixpkgs.nixlore.dev>
References: <241637@nixpkgs.nixlore.dev> <241637.rc1253000212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241637#discussion_r1253636312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
> @@ -1,27 +1,31 @@
> [...]
> +, stevedore
>  }:
>  
>  buildPythonPackage rec {
>    pname = "cliff";
> -  version = "4.2.0";
> +  version = "4.3.0";
> +  format = "setuptools";

Could it be actually coming from the tests here https://github.com/fabaff/nixpkgs/blob/cliff-bump/pkgs/development/python-modules/cliff/tests.nix#L10 ?
