From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Sat, 17 Apr 2021 17:53:16 +0000
Message-ID: <106465.rc615285675@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc615281536@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc615281536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r615285675
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,12 +1,39 @@
> -{ lib, stdenv, fetchurl, pkg-config, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, fetchgit, darwin } :
> +{ lib, stdenv, fetchurl, fetchgit
> +, pkg-config, makeWrapper,

GitHub says "This suggestion is invalid because no changes were made to the code."
