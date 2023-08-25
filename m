From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: 10.20.0 -> 10.20.1; added maintainer
Date: Fri, 25 Aug 2023 04:30:45 +0000
Message-ID: <250476.rc1305121901@nixpkgs.nixlore.dev>
In-Reply-To: <250476.rc1305114525@nixpkgs.nixlore.dev>
References: <250476@nixpkgs.nixlore.dev> <250476.rc1305114525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250476#discussion_r1305121901
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, lib, fetchFromGitHub, buildGoModule }:
> +{ stdenv, lib, fetchFromGitHub, buildGoModule, azure-storage-azcopy, testers }:

Good catch, fixed and squashed in https://github.com/NixOS/nixpkgs/pull/250476/commits/19154f8b9effbad10db55b44cb773073352a7251
