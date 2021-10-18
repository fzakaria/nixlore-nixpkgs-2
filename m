From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmusfm: use versiont tags, add compile options
Date: Mon, 18 Oct 2021 21:15:46 +0000
Message-ID: <142135.rc731322197@nixpkgs.nixlore.dev>
In-Reply-To: <142135.rc731310086@nixpkgs.nixlore.dev>
References: <142135@nixpkgs.nixlore.dev> <142135.rc731310086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142135#discussion_r731322197
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -1,21 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, curl, libnotify, gdk-pixbuf }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, curl, libnotify
> +, gdk-pixbuf, libnotifySupport ? true, debug ? false }:

Perhaps in a headless setup where you don't want to pull in all those dependencies.
