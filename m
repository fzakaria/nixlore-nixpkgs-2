From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vsc-leetcode-cli: use buildNpmPackage
Date: Fri, 01 Sep 2023 02:47:42 +0000
Message-ID: <252441.rc1312475729@nixpkgs.nixlore.dev>
In-Reply-To: <252441.rc1312326003@nixpkgs.nixlore.dev>
References: <252441@nixpkgs.nixlore.dev> <252441.rc1312326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252441#discussion_r1312475729
X-GitHub-Login: Lord-Valen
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

Because it isn't 2.8.1? Seems like 2.8.1 was published to NPM but not pushed to GitHub. The package.json on GitHub still has version 2.8.0 whereas NPM has ... 2.8.1. There may be no other differences and I don't care to diff it but even that one change is enough of a distinguishing characteristic for me.
