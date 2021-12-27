From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcoap: 4.2.1 -> 4.3.0
Date: Mon, 27 Dec 2021 14:19:25 +0000
Message-ID: <152325.rc775517404@nixpkgs.nixlore.dev>
In-Reply-To: <152325.rc775493938@nixpkgs.nixlore.dev>
References: <152325@nixpkgs.nixlore.dev> <152325.rc775493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152325#discussion_r775517404
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
> @@ -1,26 +1,29 @@
> -{ fetchFromGitHub, automake, autoconf, which, pkg-config, libtool, lib, stdenv }:
> +{ fetchFromGitHub, automake, autoconf, which, pkg-config, libtool, lib, stdenv, gnutls, asciidoc, doxygen
> +, tls ? true
> +, docs ? true

Yes, I think "with" is slightly more common.
