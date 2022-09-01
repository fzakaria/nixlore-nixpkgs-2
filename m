From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xml2rfc: 3.14.1 -> 3.14.2
Date: Thu, 01 Sep 2022 09:47:21 +0000
Message-ID: <188910.c1234034495@nixpkgs.nixlore.dev>
In-Reply-To: <188910@nixpkgs.nixlore.dev>
References: <188910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188910#issuecomment-1234034495
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary fails to run
```
[nix-shell:~/.cache/nixpkgs-review/pr-188910]$ ./results/xml2rfc/bin/xml2rfc 
Traceback (most recent call last):
  File "/nix/store/dyi98aiw19jxb3biyllzx7cmwxfirdim-python3.10-xml2rfc-3.14.2/bin/.xml2rfc-wrapped", line 6, in <module>
    from xml2rfc.run import main
  File "/nix/store/xnrqb587cl2h26zc2lmgaiqwmmmww2xl-python3.9-xml2rfc-3.14.2/lib/python3.9/site-packages/xml2rfc/__init__.py", line 14, in <module>
    from xml2rfc.parser import  XmlRfcError, CachingResolver, XmlRfcParser, XmlRfc
  File "/nix/store/xnrqb587cl2h26zc2lmgaiqwmmmww2xl-python3.9-xml2rfc-3.14.2/lib/python3.9/site-packages/xml2rfc/parser.py", line 10, in <module>
    import lxml.etree
ModuleNotFoundError: No module named 'lxml.etree'
```
@vcunat @yrashk
