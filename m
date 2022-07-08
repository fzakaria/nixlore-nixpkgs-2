From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Fri, 08 Jul 2022 15:45:28 +0000
Message-ID: <180348.rc916941086@nixpkgs.nixlore.dev>
In-Reply-To: <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916941086
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchgit, libsForQt5, git, lib }:

`lib, stdenv, fetch*` usually go first in the list. Looks like it's a very popular convention in other `.nix` files. Not sure if it's documented explicitly enywhere. Adding it here to consider in case you already need to remove `, git`.
