From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.52 -> 2.4.53
Date: Mon, 14 Mar 2022 11:42:13 +0000
Message-ID: <164102.rc825857388@nixpkgs.nixlore.dev>
In-Reply-To: <164102.patch.6bf333697510@nixpkgs.nixlore.dev>
References: <164102@nixpkgs.nixlore.dev> <164102.patch.6bf333697510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164102#discussion_r825857388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, perl, zlib, apr, aprutil, pcre, libiconv, lynx
> +{ lib, stdenv, fetchurl, perl, zlib, apr, aprutil, pcre2, libiconv, lynx

> The older, but still widely deployed PCRE library, originally released in 1997, is at version 8.45. This version of PCRE is now at end of life, and is no longer being actively maintained. Version 8.45 is expected to be the final release of the older PCRE library, and new projects should use PCRE2 instead.

http://www.pcre.org/
