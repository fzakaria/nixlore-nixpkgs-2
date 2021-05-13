From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebook2cw: fix darwin build
Date: Thu, 13 May 2021 20:42:27 +0000
Message-ID: <122801.rc632091603@nixpkgs.nixlore.dev>
In-Reply-To: <122801.rc632004982@nixpkgs.nixlore.dev>
References: <122801@nixpkgs.nixlore.dev> <122801.rc632004982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122801#discussion_r632091603
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ebook2cw/Makefile.patch b/pkgs/applications/radio/ebook2cw/Makefile.patch
> @@ -1,8 +1,29 @@
> [...]
>  +++ b/Makefile
> -@@ -41,6 +41,7 @@ install:
> +@@ -24,23 +24,24 @@ endif
> + all: ebook2cw
> + 
> + ebook2cw: ebook2cw.c codetables.h
> +-	gcc ebook2cw.c -pedantic -Wall -lm $(LDFLAGS) $(CFLAGS) -o ebook2cw
> ++	$(CC) ebook2cw.c -pedantic -Wall -lm $(LDFLAGS) $(CFLAGS) -o ebook2cw

The issue tracker appears to be private. I guess I'll mail them to make them aware of our patches. 😕
