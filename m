From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-mac: json support
Date: Tue, 08 Sep 2020 08:56:59 +0000
Message-ID: <97343.rc484760902@nixpkgs.nixlore.dev>
In-Reply-To: <97343.rc484515897@nixpkgs.nixlore.dev>
References: <97343@nixpkgs.nixlore.dev> <97343.rc484515897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97343#discussion_r484760902
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, ncurses, pkgconfig, texinfo, libxml2, gnutls, gettext, autoconf, automake
> +{ stdenv, fetchurl, ncurses, pkgconfig, texinfo, libxml2, gnutls, gettext, autoconf, automake, jansson

Argh, not sure how I missed that out in this PR. Have updated it, cheers 👍
