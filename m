From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 15 Apr 2021 09:48:06 +0000
Message-ID: <104457.rc613925001@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.fd2616c92c81@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.fd2616c92c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r613925001
X-GitHub-Login: alyssais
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

Why change to taking `perlPackages` when we are already in a perl package?
