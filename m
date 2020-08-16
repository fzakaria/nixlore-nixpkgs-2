From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20200626 -> 20200814
Date: Sun, 16 Aug 2020 13:09:47 +0000
Message-ID: <95095.rc471111214@nixpkgs.nixlore.dev>
In-Reply-To: <95095.rc471111004@nixpkgs.nixlore.dev>
References: <95095@nixpkgs.nixlore.dev> <95095.rc471111004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95095#discussion_r471111214
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -1,18 +1,18 @@
>  { stdenv, fetchFromGitHub, gettext, makeWrapper, tcl, which, writeScript
>  , ncurses, perl , cyrus_sasl, gss, gpgme, kerberos, libidn, libxml2, notmuch, openssl
>  , lmdb, libxslt, docbook_xsl, docbook_xml_dtd_42, elinks, mailcap, runtimeShell, sqlite, zlib
> -, glibcLocales
> +, glibcLocales, fetchpatch

Fixed :-)
