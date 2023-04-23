From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: 4.7.1 -> 4.8.0
Date: Sun, 23 Apr 2023 20:10:02 +0000
Message-ID: <227608.c1519146005@nixpkgs.nixlore.dev>
In-Reply-To: <227608@nixpkgs.nixlore.dev>
References: <227608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227608#issuecomment-1519146005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To see a Web App in action, try our sample [@DurgerKingBot](https://t.me/durgerkingbot).

Doesn#t work for me 
![image](https://user-images.githubusercontent.com/7258858/233863159-3b90c789-8e7e-4d53-b257-f7fd6d8b826b.png)


With the current version of telegram on master I get a segfault.

```
 ➜ sudo -E strace $(which telegram-desktop)
execve("/etc/profiles/per-user/sandro/bin/telegram-desktop", ["/etc/profiles/per-user/sandro/bi"...], 0x7ffd805d25d0 /* 179 vars */) = 0
brk(NULL)             = 0xe43000
arch_prctl(0x3001 /* ARCH_??? */, 0x7ffdeee9ac40) = -1 EINVAL (Invalid argument)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x8} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault
```
