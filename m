From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 06 Oct 2023 11:39:02 +0000
Message-ID: <257780.rc1348609651@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1345827740@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1345827740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1348609651
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,268 @@
> [...]
> +, openpgl
> +, mesa
> +, runCommand
> +, version, hashes, isLTS
> +}:
> +
> +let
> +  python = python310Packages.python;

.... I've realized that I have no idea how to test `withPackages`, so I need your help. I have no idea if it works.

I also don't know how to help you modify your package so it works with the new system.
