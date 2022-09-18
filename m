From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cocotb: 1.6.2 -> 1.7.1
Date: Sun, 18 Sep 2022 11:41:20 +0000
Message-ID: <191701.rc973706883@nixpkgs.nixlore.dev>
In-Reply-To: <191701.patch.6165ee3d3598@nixpkgs.nixlore.dev>
References: <191701@nixpkgs.nixlore.dev> <191701.patch.6165ee3d3598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191701#discussion_r973706883
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -12,15 +12,15 @@
> [...]
>    pname = "cocotb";
> -  version = "1.6.2";
> +  version = "1.7.1";
>  
>    # - we need to use the tarball from PyPi
>    #   or the full git checkout (with .git)
>    # - using fetchFromGitHub will cause a build failure,
>    #   because it does not include required metadata

This no longer seems to be true.
