From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vsc-leetcode-cli: use buildNpmPackage
Date: Thu, 31 Aug 2023 21:57:44 +0000
Message-ID: <252441.rc1312326003@nixpkgs.nixlore.dev>
In-Reply-To: <252441.patch.72ed25bfb71c@nixpkgs.nixlore.dev>
References: <252441@nixpkgs.nixlore.dev> <252441.patch.72ed25bfb71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252441#discussion_r1312326003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vsc-leetcode-cli/default.nix b/pkgs/tools/misc/vsc-leetcode-cli/default.nix
> @@ -0,0 +1,25 @@
> +{ buildNpmPackage, fetchFromGitHub, lib }:
> +
> +buildNpmPackage {
> +  pname = "vsc-leetcode-cli";
> +  version = "unstable-2021-04-11";

Why don't we use the most recent commit and call it 2.8.1. Pretty sure that corresponds to what's on NPM.
