From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgrss: support cross-compilation
Date: Thu, 07 Oct 2021 19:19:04 +0000
Message-ID: <140877.rc724464995@nixpkgs.nixlore.dev>
In-Reply-To: <140877.rc724460087@nixpkgs.nixlore.dev>
References: <140877@nixpkgs.nixlore.dev> <140877.rc724460087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140877#discussion_r724464995
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgrss/default.nix b/pkgs/development/libraries/libgrss/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, fetchpatch, pkg-config, vala, gobject-introspection, gtk-doc, docbook_xsl, docbook_xml_dtd_412, glib, libxml2, libsoup, gnome }:
> +{ lib, stdenv, fetchurl, fetchpatch, pkg-config, vala, gobject-introspection, gtk-doc, docbook_xsl, docbook_xml_dtd_412, glib, libxml2, libsoup, gnome, buildPackages }:

It's indeed better to split it up, done.
