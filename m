From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] palemoon: 29.3.0 -> 29.4.0.1
Date: Fri, 20 Aug 2021 22:11:53 +0000
Message-ID: <134844.c902983712@nixpkgs.nixlore.dev>
In-Reply-To: <134844@nixpkgs.nixlore.dev>
References: <134844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134844#issuecomment-902983712
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
78 0:46.54(B Traceback (most recent call last):
78 0:46.54(B   File "/build/source/platform/config/pythonpath.py", line 56, in <module>
78 0:46.54(B     main(sys.argv[1:])
78 0:46.54(B   File "/build/source/platform/config/pythonpath.py", line 48, in main
78 0:46.54(B     execfile(script, frozenglobals)
78 0:46.54(B   File "/build/source/platform/python/mozbuild/mozbuild/action/xpidl-process.py", line 20, in <module>
78 0:46.54(B     from xpidl.typelib import write_typelib
78 0:46.54(B   File "/build/source/platform/xpcom/idl-parser/xpidl/typelib.py", line 13, in <module>
78 0:46.55(B     import xpt
78 0:46.55(B EOFError: EOF read where object expected
```
[This sometimes happens to reviewers as well.](https://github.com/NixOS/nixpkgs/pull/107329#issuecomment-749120042) I'm unsure what causes this and I haven't been able to replicate it either, maybe low amounts of RAM / storage but that doesn't seem very likely to me. This happened on the original PR as well, but everything builds fine on my end.

![Bildschirmfoto_2021-08-21_00-10-50](https://user-images.githubusercontent.com/23431373/130298190-5abff43d-c778-4af3-bcdf-06250ca6ed67.png)
