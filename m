From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Tue, 22 Aug 2023 12:59:38 +0000
Message-ID: <249665.c1688141552@nixpkgs.nixlore.dev>
In-Reply-To: <249665@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#issuecomment-1688141552
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now failing at:

```
> ../../../../C/Sha256Opt.c:319:54: fatal error: empty expression statement has no effect; remove unnecessary ';' to silence this warning [-Wextra-semi-stmt]
       >     R16 ( 0, NNN, NNN, SM1, NNN, SM1, SM2, SM1, SM2 );
       >                                                      ^
       > 1 error generated.
```
