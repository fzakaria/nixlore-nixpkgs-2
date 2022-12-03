From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aoc-cli: init at 0.11.0
Date: Sat, 03 Dec 2022 03:06:08 +0000
Message-ID: <204187.rc1038670145@nixpkgs.nixlore.dev>
In-Reply-To: <204187.rc1038668460@nixpkgs.nixlore.dev>
References: <204187@nixpkgs.nixlore.dev> <204187.rc1038668460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204187#discussion_r1038670145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aoc-cli/default.nix b/pkgs/tools/misc/aoc-cli/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, darwin

Lets move this discussion out of this PR but IMO if we want to remove the inherits we should shorten the attr path by eg removing darwin and frameworks.
