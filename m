From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 23 Apr 2021 05:46:45 +0000
Message-ID: <104457.rc618952493@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc613925001@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc613925001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r618952493
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -1,42 +1,39 @@
> -{ buildPerlPackage, lib, fetchurl, fetchpatch, makeWrapper
> -, DBDSQLite, EmailMIME, IOSocketSSL, IPCRun, Plack, PlackMiddlewareReverseProxy
> -, SearchXapian, TimeDate, URI
> -, git, highlight, openssl, xapian
> +{ stdenv, lib, fetchurl, fetchpatch, makeWrapper
> +, perlPackages, git, gnumake, highlight, openssl, xapian

I've changed to using explicit inputs.
