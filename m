From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.0.0 -> 29.0.1
Date: Fri, 12 Feb 2021 16:20:08 +0000
Message-ID: <112722.c778292544@nixpkgs.nixlore.dev>
In-Reply-To: <112722@nixpkgs.nixlore.dev>
References: <112722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112722#issuecomment-778292544
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
78 0:50.35(B Traceback (most recent call last):
78 0:50.35(B   File "/build/source/platform/config/pythonpath.py", line 56, in <module>
78 0:50.35(B     main(sys.argv[1:])
78 0:50.35(B   File "/build/source/platform/config/pythonpath.py", line 48, in main
78 0:50.35(B     execfile(script, frozenglobals)
78 0:50.35(B   File "/build/source/platform/python/mozbuild/mozbuild/action/xpidl-process.py", line 20, in <module>
78 0:50.35(B     from xpidl.typelib import write_typelib
78 0:50.35(B   File "/build/source/platform/xpcom/idl-parser/xpidl/typelib.py", line 13, in <module>
78 0:50.35(B     import xpt
78 0:50.35(B EOFError: EOF read where object expected
78 0:50.35(B make[6]: *** [Makefile:45: ../../../dist/bin/components/content_geckomediaplugins.xpt] Error 1
```
*May* be due to not enough memory at the time of the build? Really hope it's not the build process being flakey somehow… See https://github.com/NixOS/nixpkgs/pull/107329#issuecomment-751498608.
