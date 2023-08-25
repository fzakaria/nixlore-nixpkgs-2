From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: 10.20.0 -> 10.20.1; added maintainer
Date: Fri, 25 Aug 2023 04:18:28 +0000
Message-ID: <250476.rc1305114525@nixpkgs.nixlore.dev>
In-Reply-To: <250476.patch.19154f8b9eff@nixpkgs.nixlore.dev>
References: <250476@nixpkgs.nixlore.dev> <250476.patch.19154f8b9eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250476#discussion_r1305114525
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, lib, fetchFromGitHub, buildGoModule }:
> +{ stdenv, lib, fetchFromGitHub, buildGoModule, azure-storage-azcopy, testers }:

This looks like it should be removed.
