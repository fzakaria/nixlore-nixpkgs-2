From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tuxfetch: init at 0.1.0
Date: Sat, 21 May 2022 10:44:17 +0000
Message-ID: <173307.c1133598256@nixpkgs.nixlore.dev>
In-Reply-To: <173307@nixpkgs.nixlore.dev>
References: <173307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173307#issuecomment-1133598256
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On another host I get:

```bash
...ew/pr-173307]$ ./results/tuxfetch/bin/tuxfetch 
[...]
     aur        arch                        |UpTime    : 4d 4h 13m 
    rpm          suse                       |Terminal  : .nix-review-wra
   deb            enos                      |WM        : 
   MMM            MMMM                      |CPU       : Intel Core Processor (Skylake, IBRS)
thread 'main' panicked at 'index out of bounds: the len is 1 but the index is 2', /build/tuxfetch-0.1.0-vendor.tar.gz/nixinfo/src/lib.rs:73:17
 __| ".        |\OS"vim                                                                                                                       note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
 |    `.       | `' \al
```
