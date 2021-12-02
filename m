From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Thu, 02 Dec 2021 10:05:14 +0000
Message-ID: <147690.rc760938241@nixpkgs.nixlore.dev>
In-Reply-To: <147690@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r760938241
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/writeStringReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/writeStringReferencesToFile.nix
> @@ -1,9 +1,11 @@
> -{ callPackage, lib, pkgs, runCommand, writeText, writeStringReferencesToFile }:
> +{ callPackage, lib, pkgs, runCommand, writeText, concatText, writeStringReferencesToFile }:

This is the writeStringReferencesToFile test.

Please create a separate file in this directory and a new attribute in `pkgs/test/default.nix`.
