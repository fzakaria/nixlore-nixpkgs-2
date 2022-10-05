From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Wed, 05 Oct 2022 19:50:54 +0000
Message-ID: <194337.rc988288630@nixpkgs.nixlore.dev>
In-Reply-To: <194337.rc987787877@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.rc987787877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r988288630
X-GitHub-Login: andersk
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

This derivation is aliased as `python2Packages.ortools`.

https://github.com/NixOS/nixpkgs/blob/fd54651f5ffb4a36e8463e0c327a78442b26cbe7/pkgs/top-level/python-packages.nix#L6515
