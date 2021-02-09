From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Tue, 09 Feb 2021 00:07:51 +0000
Message-ID: <108750.rc572465546@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572138099@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572138099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572465546
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,23 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash,
> -  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin }:
> +  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin,

Nae, I mean in function parameters. _Anonymous function called without required argument 'Cocoa'_. See current code in the patch, that's how I tried to fix this. Just changing `darwin` to `Cocoa` would not build.

… `xz, imagemagick, Cocoa?[], libuchardet` …
