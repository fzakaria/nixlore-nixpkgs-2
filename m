From: "seam345" <seam345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pandoc_2.19.2_=E2=86=92_3.1.1?=
Date: Sat, 25 Mar 2023 15:55:12 +0000
Message-ID: <221165.c1483856273@nixpkgs.nixlore.dev>
In-Reply-To: <221165@nixpkgs.nixlore.dev>
References: <221165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221165#issuecomment-1483856273
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to preface with "I have no idea what I was doing" but I was able to get it to compile with these changes from master https://github.com/seam345/nixpkgs/commit/89e6e477c8357a087e863db562d2fa8d9fe5ba29
```
$ nix-shell -p haskellPackages.pandoc-cli -I nixpkgs=https://github.com/seam345/nixpkgs/archive/89e6e477c8357a087e863db562d2fa8d9fe5ba29.tar.gz
$ pandoc --version
pandoc 3.1
Features: +server +lua
Scripting engine: Lua 5.4
User data directory: /home/sean/.local/share/pandoc
Copyright (C) 2006-2023 John MacFarlane. Web:  https://pandoc.org
This is free software; see the source for copying conditions. There is no
warranty, not even for merchantability or fitness for a particular purpose.
```

This **may** be helpful to the person who actually understands how all the Haskell things work todo it properly, or if someone just wants to grab it from my branch for now :)
