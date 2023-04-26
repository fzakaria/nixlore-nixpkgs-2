From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write-qt-apps-hook.sh: use make-binary-wrapper for significant speedups
Date: Wed, 26 Apr 2023 21:20:07 +0000
Message-ID: <225881.c1524059675@nixpkgs.nixlore.dev>
In-Reply-To: <225881@nixpkgs.nixlore.dev>
References: <225881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225881#issuecomment-1524059675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same

```
 ➜ strace telegram-desktop
execve("/etc/profiles/per-user/user/bin/telegram-desktop", ["telegram-desktop"], 0x7fff4612eaf0 /* 175 vars */) = 0
brk(NULL)             = 0x2143000
arch_prctl(0x3001 /* ARCH_??? */, 0x7ffe7105f100) = -1 EINVAL (Invalid argument)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x8} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)
```
