From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings terminated by signal SIGSEGV
Date: Thu, 27 Jul 2023 11:19:39 +0000
Message-ID: <171361.c1653416015@nixpkgs.nixlore.dev>
In-Reply-To: <171361@nixpkgs.nixlore.dev>
References: <171361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171361#issuecomment-1653416015
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered this issue as well. Any ideas @abdelq ? Here's my output:

```
$ env LD_DEBUG=libs nvidia-settings 2>&1 | grep libEGL
     31359:	find library=libEGL.so.1 [0]; searching
     31359:	  trying file=/etc/sane-libs/libEGL.so.1
     31359:	  trying file=/nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0/lib/libEGL.so.1
     31359:	  trying file=/nix/store/gyyjf66hpmqqza2y6c5pj4flp2kzkzgr-pixman-0.42.2/lib/libEGL.so.1
     31359:	  trying file=/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib/libEGL.so.1
     31359:	  trying file=/nix/store/2f8d23294hw4wcxwy748qrr1279vfk4y-freetype-2.13.0/lib/libEGL.so.1
     31359:	  trying file=/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/glibc-hwcaps/x86-64-v3/libEGL.so.1
     31359:	  trying file=/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/glibc-hwcaps/x86-64-v2/libEGL.so.1
     31359:	  trying file=/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libEGL.so.1
     31359:	calling init: /nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libEGL.so.1
```
