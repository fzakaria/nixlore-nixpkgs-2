From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcoap: 4.2.1 -> 4.3.0
Date: Tue, 28 Dec 2021 13:51:41 +0000
Message-ID: <152325.rc775918069@nixpkgs.nixlore.dev>
In-Reply-To: <152325.rc775493938@nixpkgs.nixlore.dev>
References: <152325@nixpkgs.nixlore.dev> <152325.rc775493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152325#discussion_r775918069
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
> @@ -1,26 +1,29 @@
> -{ fetchFromGitHub, automake, autoconf, which, pkg-config, libtool, lib, stdenv }:
> +{ fetchFromGitHub, automake, autoconf, which, pkg-config, libtool, lib, stdenv, gnutls, asciidoc, doxygen
> +, tls ? true
> +, docs ? true

I'm using `with` now.
