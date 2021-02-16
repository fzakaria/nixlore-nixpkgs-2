From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 00:42:32 +0000
Message-ID: <113244.rc576485471@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r590817834@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r590817834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576485471
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/dispatch.nix b/pkgs/applications/version-management/sourcehut/dispatch.nix
> @@ -1,15 +1,15 @@
> -{ lib, fetchgit, buildPythonPackage
> +{ stdenv, lib, fetchgit, buildPythonPackage

Please don't resurrect `stdenv` references. If they are necessary, they should be in this list in the order it appears (and `lib` is always first).
