From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Mon, 04 Oct 2021 12:21:51 +0000
Message-ID: <138811.rc721310048@nixpkgs.nixlore.dev>
In-Reply-To: <138811@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r721310048
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/force-etc.patch b/pkgs/tools/system/htop/force-etc.patch
> @@ -0,0 +1,43 @@
> [...]
> +index ce50d0f..27af87e 100644
> +--- a/Makefile.am
> ++++ b/Makefile.am
> +@@ -16,7 +16,7 @@ pixmap_DATA = htop.png
> + appicondir = $(datadir)/icons/hicolor/scalable/apps
> + appicon_DATA = htop.svg
> +
> +-AM_CFLAGS += -pedantic -std=c99 -D_XOPEN_SOURCE_EXTENDED -DSYSCONFDIR="\"$(sysconfdir)\"" -I"$(top_srcdir)/$(my_htop_platform)"

this should be accessible via the `--sysconfdir` configure flag
