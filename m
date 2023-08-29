From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-glob: use buildNpmPackage
Date: Tue, 29 Aug 2023 07:51:15 +0000
Message-ID: <250077.rc1308366424@nixpkgs.nixlore.dev>
In-Reply-To: <250077.r1599738157@nixpkgs.nixlore.dev>
References: <250077@nixpkgs.nixlore.dev> <250077.r1599738157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250077#discussion_r1308366424
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glob/default.nix b/pkgs/tools/misc/glob/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "glob";

we might want to name it node-glob [like most distros](https://repology.org/project/node:glob/versions)
