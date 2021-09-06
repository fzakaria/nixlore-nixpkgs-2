From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgcffiles: 1.0.6 -> 1.0.7
Date: Mon, 06 Sep 2021 11:22:38 +0000
Message-ID: <132634.c913570864@nixpkgs.nixlore.dev>
In-Reply-To: <132634@nixpkgs.nixlore.dev>
References: <132634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132634#issuecomment-913570864
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the tightvnc package:

```
make Makefiles
making Makefiles in libvncauth...
make[1]: Entering directory '/build/vnc_unixsrc'
Imakefile.c:20:2: Include file Imake.tmpl not found
imake: Exit code 1.
  Stop.
make[1]: *** [Makefile:986: libvncauth/Makefile] Error 1
make[1]: Leaving directory '/build/vnc_unixsrc'
make: [Makefile:994: Makefiles] Error 2 (ignored)
make includes
including in ./libvncauth...
make[1]: Entering directory '/build/vnc_unixsrc/libvncauth'
make[1]: *** No rule to make target 'includes'.  Stop.
make[1]: Leaving directory '/build/vnc_unixsrc/libvncauth'
make: *** [Makefile:1052: includes] Error 2
