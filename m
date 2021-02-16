From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bmap-tools: 3.4 -> 3.6
Date: Tue, 16 Feb 2021 07:59:03 +0000
Message-ID: <113254.r590960354@nixpkgs.nixlore.dev>
In-Reply-To: <113254@nixpkgs.nixlore.dev>
References: <113254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113254#pullrequestreview-590960354
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails with
```
$ bmaptool 
Traceback (most recent call last):
  File "/nix/store/px8wbf36ar1nxkmsj86w48xyd9vgwa2c-bmap-tools-3.6/bin/.bmaptool-wrapped", line 6, in <module>
    from bmaptools.CLI import main
  File "/nix/store/px8wbf36ar1nxkmsj86w48xyd9vgwa2c-bmap-tools-3.6/lib/python2.7/site-packages/bmaptools/CLI.py", line 42, in <module>
    from bmaptools import BmapCreate, BmapCopy, BmapHelpers, TransRead
  File "/nix/store/px8wbf36ar1nxkmsj86w48xyd9vgwa2c-bmap-tools-3.6/lib/python2.7/site-packages/bmaptools/BmapCopy.py", line 65, in <module>
    from six import reraise
ImportError: No module named six
```
