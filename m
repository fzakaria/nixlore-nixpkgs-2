From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Mon, 03 Oct 2022 15:43:44 +0000
Message-ID: <194238.rc985953119@nixpkgs.nixlore.dev>
In-Reply-To: <194238.patch.77b091095252@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.patch.77b091095252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r985953119
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -1,5 +1,11 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ pkgs, lib, nodejs, stdenv, buildGoModule, fetchFromGitHub }:

This shouldn't import `pkgs` -- import the packages you need individually.
