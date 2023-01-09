From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Ocaml packages fix build on darwin
Date: Mon, 09 Jan 2023 14:04:24 +0000
Message-ID: <209132.rc1064674823@nixpkgs.nixlore.dev>
In-Reply-To: <209132.rc1062088358@nixpkgs.nixlore.dev>
References: <209132@nixpkgs.nixlore.dev> <209132.rc1062088358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209132#discussion_r1064674823
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gstreamer/default.nix b/pkgs/development/ocaml-modules/gstreamer/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildDunePackage, fetchFromGitHub, dune-configurator, pkg-config, glib, gst_all_1 }:
> +{ lib, stdenv, buildDunePackage, fetchFromGitHub, dune-configurator, AppKit, Foundation, pkg-config, glib, gst_all_1 }:

I would prefer it to be in a separate PR whose name starts with treewide.
