From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Mon, 05 Apr 2021 02:29:17 +0000
Message-ID: <116067.rc606890592@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc606308416@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc606308416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r606890592
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/0.6-Makefile.patch b/pkgs/tools/misc/empty/0.6-Makefile.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -16,7 +16,7 @@ LIBS =	-lutil
> + PREFIX = /usr/local
> + 
> + all:
> +-	${CC} ${CFLAGS} -Wall ${LIBS} -o empty empty.c
> ++	${CC} ${CFLAGS} -Wall -o empty empty.c ${LIBS}

Leaving it be.
