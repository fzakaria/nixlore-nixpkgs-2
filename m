From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Fri, 08 Jan 2021 08:47:14 +0000
Message-ID: <108750.rc553813062@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc553807360@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc553807360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r553813062
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,22 @@
>  { stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkgconfig, wxGTK30, glib, pcre, m4, bash,
> -  xdg_utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin }:
> +  xdg_utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin, libuchardet, spdlog, xercesc, fmt, openssl, libssh, samba, neon, libnfs, libarchive }:

`darwin` is in prior code written by package maintainer. I won't dare change that. Especially that it's for Mac, which I can't test.
