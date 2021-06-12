From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: fix cross-compilation
Date: Sat, 12 Jun 2021 12:35:37 +0000
Message-ID: <104778.c860047728@nixpkgs.nixlore.dev>
In-Reply-To: <104778@nixpkgs.nixlore.dev>
References: <104778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104778#issuecomment-860047728
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take a stab. Anything special you'd like me to take a look at, or is it that you haven't succeeded making it actually cross-compile properly?

Note to self, this is the error:

```
checking if aarch64-unknown-linux-gnu-gcc understands -fno-gcse... yes
checking if aarch64-unknown-linux-gnu-gcc understands -fno-strict-aliasing... yes
checking if aarch64-unknown-linux-gnu-gcc understands -fno-crossjumping... yes
checking if aarch64-unknown-linux-gnu-gcc understands -fno-reorder-blocks... yes
checking if aarch64-unknown-linux-gnu-gcc understands -falign-labels=1... yes
checking if aarch64-unknown-linux-gnu-gcc understands -falign-loops=1... yes
checking if aarch64-unknown-linux-gnu-gcc understands -falign-jumps=1... yes
checking how to suppress 'unused variable' warnings... __attribute__((unused))
checking how to invoke m4... m4 -s
checking for gforth... echo "You need to configure with a gforth in \$PATH to build this part" && false
checking for ./arch/generic/asm.fs... configure: error: cannot check for file existence when cross compiling
```

Not gonna work on this today, but I'll take a look in the upcoming days.
