From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Wed, 19 Jan 2022 13:16:23 +0000
Message-ID: <146451.c1016455668@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1016455668
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update of mercurial, TortoiseHG (GUI app for mercurial) is broken because of version mismatch
```
#!python
    ** Mercurial version (6.0.1).  TortoiseHg version (5.9)
    ** Command: 
    ** CWD: /home/artem/Projects/microsoft-di-add-refactoring
    ** Encoding: UTF-8
    ** Extensions loaded: 
    ** Python version: 3.9.9 (main, Nov 15 2021, 18:05:17) [GCC 10.3.0]
    ** System: Linux nixos 5.10.90 #1-NixOS SMP Wed Jan 5 11:40:34 UTC 2022 x86_64
    ** Qt-5.15.3 PyQt-5.15.4 QScintilla-2.13.1
    
    This version of TortoiseHg requires Mercurial version 5.8.n to 5.9.n, but found 6.0.1
```
Probably this two packages should be updated in a lockstep, or TortoiseHG should somehow freeze its required mercurial version
