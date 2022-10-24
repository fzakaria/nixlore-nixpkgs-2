From: "gfauredev" <gfauredev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: 1.218-5 -> 1.219-1
Date: Mon, 24 Oct 2022 07:51:58 +0000
Message-ID: <197428.c1288568002@nixpkgs.nixlore.dev>
In-Reply-To: <197428@nixpkgs.nixlore.dev>
References: <197428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197428#issuecomment-1288568002
X-GitHub-Login: gfauredev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this build error since today :
```
netcat.c:50:11: fatal error: bsd/readpassphrase.h: No such file or directory
   50 | # include <bsd/readpassphrase.h>
```
Perhaps the build still needs libbsd.
