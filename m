From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Fri, 07 Oct 2022 10:38:17 +0000
Message-ID: <194337.rc989947492@nixpkgs.nixlore.dev>
In-Reply-To: <194337.rc987787877@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.rc987787877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r989947492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,109 +1,95 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "or-tools";
> -  version = "9.1";
> -  disabled = python.pythonOlder "3.6";  # not supported upstream
> +  version = "9.4";
> +  disabled = python.pythonOlder "3.6"; # not supported upstream

You are sure? python-package is for python3 only and python2Packages is mostly broken except some specific packages.
