From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 04:41:36 +0000
Message-ID: <132617.rc682281682@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682281375@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682281375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682281682
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -623,6 +623,7 @@ in
>  
>    mkShell = callPackage ../build-support/mkshell { };
>    mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
> +  minimalMkShell = callPackage ../build-support/mkshell/minimal.nix { };

Will rename.
