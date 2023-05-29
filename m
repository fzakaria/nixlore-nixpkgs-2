From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13: drop already upstreamed mingwW64 patch
Date: Mon, 29 May 2023 21:42:20 +0000
Message-ID: <234887.c1567537333@nixpkgs.nixlore.dev>
In-Reply-To: <234887@nixpkgs.nixlore.dev>
References: <234887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234887#issuecomment-1567537333
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might require more fixes to provide the libc:
```
./gthr-default.h:34:10: fatal error: mcfgthread/gthr.h: No such file or directory
   34 | #include <mcfgthread/gthr.h>
      |          ^~~~~~~~~~~~~~~~~~~
```
