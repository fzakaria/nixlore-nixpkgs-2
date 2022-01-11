From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spidermonkey: Add riscv64 support
Date: Tue, 11 Jan 2022 00:04:11 +0000
Message-ID: <125301.c1009470780@nixpkgs.nixlore.dev>
In-Reply-To: <125301@nixpkgs.nixlore.dev>
References: <125301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125301#issuecomment-1009470780
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can run the `js` executable under binfmt and it should give you a JS REPL.

Ah! Didn't know it ships a REPL.

In that case:

```
$ qemu-riscv64 /nix/store/685c24yaqfliprb2cixjc5rlb8f5rh7v-spidermonkey-riscv64-unknown-linux-gnu-78.15.0/bin/js78 
js> 0.42 + 13
13.42
```

Works for me.
