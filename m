From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 11.2.0 -> 11.3.0
Date: Mon, 25 Apr 2022 08:23:03 +0000
Message-ID: <170121.c1108239593@nixpkgs.nixlore.dev>
In-Reply-To: <170121@nixpkgs.nixlore.dev>
References: <170121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170121#issuecomment-1108239593
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built my whole system successfully against this `gcc` and booted into it. No issues so far:

```
$ LANG=C journalctl -b | head -n1
Apr 25 09:19:34 nz kernel: Linux version 5.17.3 (nixbld@localhost) (gcc (GCC) 11.3.0, GNU ld (GNU Binutils) 2.38) #1-NixOS SMP PREEMPT Wed Apr 13 17:27:43 UTC 2022
```
