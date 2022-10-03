From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Mon, 03 Oct 2022 18:56:20 +0000
Message-ID: <194238.rc986121350@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc985953119@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc985953119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r986121350
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -1,5 +1,11 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ pkgs, lib, nodejs, stdenv, buildGoModule, fetchFromGitHub }:

Ah, yes, you're right. Most of them import each input separately. Not all though, like `matrix-appservice-slack` or `spacegun`.
