From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ftputil: 4.0.0 -> 5.0.0
Date: Thu, 18 Feb 2021 07:40:18 +0000
Message-ID: <113542.r592923038@nixpkgs.nixlore.dev>
In-Reply-To: <113542@nixpkgs.nixlore.dev>
References: <113542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113542#pullrequestreview-592923038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113542#issuecomment-781124130)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-113542/results/python38Packages.ftputil/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ftputil
>>> print(ftputil.version)
<module 'ftputil.version' from '/nix/store/rxwq2sqqjj6pcjbf68c2mhay6g1isia3-python3.8-ftputil-5.0.0/lib/python3.8/site-packages/ftputil/version.py'>
>>> with ftputil.FTPHost('ftp.fau.de', 'anonymous', '') as ftp_host:
...     print(ftp_host.listdir(ftp_host.curdir))
... 
['aminet', 'apache', 'archlinux', ... 'xbmc']
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
