From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Fri, 09 Sep 2022 06:29:23 +0000
Message-ID: <190325.c1241554360@nixpkgs.nixlore.dev>
In-Reply-To: <190325@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#issuecomment-1241554360
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```
libhttpd.c:3804:6: note: include the header <stdio.h> or explicitly provide a declaration for 'vsnprintf'
```
Weird! `<stdio.h>` _is_ included in that file: https://github.com/troglobit/merecat/blob/v2.31/src/libhttpd.c#L44
