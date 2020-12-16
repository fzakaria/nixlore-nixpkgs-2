From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outguess: init at 0.2.2
Date: Wed, 16 Dec 2020 20:07:02 +0000
Message-ID: <101824.c746933374@nixpkgs.nixlore.dev>
In-Reply-To: <101824@nixpkgs.nixlore.dev>
References: <101824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101824#issuecomment-746933374
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  make -C ./jpeg-6b-steg -f makefile.ansi 'CC=gcc -pipe -Wall -funroll-all-loops' CFLAGS=-DHAVE_STDC_HEADERS libjpeg.a
  make[1]: Entering directory '/build/source/jpeg-6b-steg'
  echo You must prepare a system-dependent jconfig.h file.
  You must prepare a system-dependent jconfig.h file.
  echo Please read the installation directions in install.doc.
  Please read the installation directions in install.doc.
  exit 1
  make[1]: *** [makefile.ansi:124: jconfig.h] Error 1
  make[1]: Leaving directory '/build/source/jpeg-6b-steg'
  make: *** [Makefile:50: jpeg-6b-steg/libjpeg.a] Error 2
```
