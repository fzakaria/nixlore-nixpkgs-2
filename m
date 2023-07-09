From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Sun, 09 Jul 2023 07:30:44 +0000
Message-ID: <241870.c1627633412@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1627633412
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make `man-db` build for you? Mine still fails with this branch applied on to of today's clean `staging`:
```
FAIL: man1/manpath.1
====================

man -E UTF-8 -l ./man1/manpath.1 produced error output:
troff:<standard input>:125: warning [p 2, 0.3i]: cannot break line
troff:<standard input>:125: warning [p 2, 0.5i]: cannot break line
troff:<standard input>:125: warning [p 2, 0.7i]: cannot break line
troff:<standard input>:125: warning [p 2, 0.8i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.0i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.2i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.3i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.5i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.7i]: cannot break line
FAIL man1/manpath.1 (exit status: 1)
```
