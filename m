From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 05 Oct 2023 01:51:10 +0000
Message-ID: <257780.rc1346676538@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1345827740@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1345827740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1346676538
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

Good idea.
