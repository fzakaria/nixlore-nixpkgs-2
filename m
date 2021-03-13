From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sat, 13 Mar 2021 13:03:42 +0000
Message-ID: <116067.rc593748854@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc593439300@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc593439300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r593748854
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/fix-cc-parameter-order.patch b/pkgs/tools/misc/empty/fix-cc-parameter-order.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -18,7 +18,7 @@ BINDIR = $(PREFIX)/bin
> + MANDIR = $(PREFIX)/man/man1
> + 
> + all:
> +-	${CC} ${CFLAGS} -Wall ${LIBS} -o empty empty.c
> ++	${CC} ${CFLAGS} -Wall -o empty empty.c ${LIBS}

Done.
