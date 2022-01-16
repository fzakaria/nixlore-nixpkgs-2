From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shtns: init at 3.5.1
Date: Sun, 16 Jan 2022 11:11:09 +0000
Message-ID: <151061.c1013855774@nixpkgs.nixlore.dev>
In-Reply-To: <151061@nixpkgs.nixlore.dev>
References: <151061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151061#issuecomment-1013855774
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on darwin with:

```
gcc -O2 -I/nix/store/0d9qj8xn6a20ikamnwpjy05cd1ms8aj7-shtns-3.5.1/include -L/nix/store/0d9qj8xn6a20ikamnwpjy05cd1ms8aj7-shtns-3.5.1/lib -O3 -D_GNU_SOURCE -c sht_kernels_a.c -o sht_kernels_a.o
/nix/store/rk4gf39gna5zdvvplsh5149d2c89y370-bash-5.1-p12/bin/bash: line 1: gcc: command not found
make: *** [Makefile:77: sht_kernels_a.o] Error 127
builder for '/nix/store/5bxa5g9pd3nxw1nfcc57na0h9ppnyy0b-shtns-3.5.1.drv' failed with exit code 2
```
