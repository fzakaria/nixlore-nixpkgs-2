From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Tue, 09 Feb 2021 16:48:23 +0000
Message-ID: <108750.rc573051199@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572444473@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572444473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r573051199
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,23 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash,
> -  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin }:
> +  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, Cocoa?[],
> +  libuchardet, spdlog, xercesc, fmt, openssl, libssh, samba, neon, libnfs, libarchive }:

OK.

Based on what I know about Nix, it should be possible to spawn a nix-shell environment which mocks itself as a proper Darwin and try building in that mode on my machine, is this so?
