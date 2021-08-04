From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 04:40:40 +0000
Message-ID: <132617.rc682281375@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.459771518d44@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.459771518d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682281375
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -623,6 +623,7 @@ in
>  
>    mkShell = callPackage ../build-support/mkshell { };
>    mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
> +  minimalMkShell = callPackage ../build-support/mkshell/minimal.nix { };

We already have `python3Minimal` and `systemdMinimal`. Maybe it should than be `mkShellMinimal` for consistency?
