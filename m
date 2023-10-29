From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 29 Oct 2023 03:52:08 +0000
Message-ID: <257780.rc1375363843@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1375320207@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1375320207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375363843
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,51 @@
> [...]
> -, mesa
> -, runCommand
> +{ lib
> +, stdenv
> +, llvmPackages_10
> +, darwin
> +, callPackage
> +, python310

@SomeoneSerge I don't think you can even override python for this one
