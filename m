From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Sat, 18 Mar 2023 15:54:07 +0000
Message-ID: <221547.c1474884014@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1474884014
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on macos 10.15:

```
FAILED: libcommon.fa.p/hw_9pfs_9p.c.o 
clang -m64 -mcx16 -Ilibcommon.fa.p -I../dtc/libfdt -Iui -I../ui -I/nix/store/xqj6x6ga84m1x7s1996m8sqimqxc1zkd-pixman-0.42.2/include/pixman-1 -I/nix/store/gq5p8ak25gbqga000837q7lsi4jra32g-libpng-apng-1.6.39-dev/include/libpng16 -I/nix/store/i7pjrdh8z80f0hkxcd31wsc41l6frfyq-spice-protocol-0.14.4/include/spice-1 -I/nix/store/jqyyjv7
clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
../hw/9pfs/9p.c:1698:36: error: use of undeclared identifier 'UTIME_NOW'
                times[0].tv_nsec = UTIME_NOW;
                                   ^

```
