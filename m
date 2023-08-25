From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] codon: 0.16.1 -> 0.16.3 + fixes
Date: Fri, 25 Aug 2023 23:26:28 +0000
Message-ID: <241723.c1694029328@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723#issuecomment-1694029328
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on `x86_64-linux`. Tested using the fibonacci code from Codon's readme. `codon run fib.py` works great but `codon build -exe fib.py` has the following error:
```
/nix/store/inq79dwl8sz1ygmfbgsmg77i5cwmdjpz-binutils-2.40/bin/ld: cannot find -lz: No such file or directory
collect2: error: ld returned 1 exit status
error: process for 'g++' exited with status 1
```
I tested with 0.16.1 and got the same error, so it doesn't seem to be a regression, but it does seem like a problem. If this is expected I'll approve, but I just wanted to bring it up.
