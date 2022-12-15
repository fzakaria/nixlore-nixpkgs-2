From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apfs fails to build on f39c0e5e8fcd6f9faa298c59e5caa7364d6d2b29
Date: Thu, 15 Dec 2022 17:26:43 +0000
Message-ID: <206278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206278
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/qjfcs6kvn5s2rpp9s2bmfb8bd46rqv8d-apfs-unstable-2022-08-15-6.0.12.drv' failed with exit code 2;
       last 10 log lines:
       >   478 |                                 submit_bh(REQ_OP_READ, 0, bh);
       >       |                                 ^~~~~~~~~
       > In file included from /build/source/inode.c:7:
       > /nix/store/9kq4psxj6k5hhaj1lif3379qkfyam32d-linux-6.0.12-dev/lib/modules/6.0.12/source/include/linux/buffer_head.h:243:5: note: declared here
       >   243 | int submit_bh(blk_opf_t, struct buffer_head *);
       >       |     ^~~~~~~~~
       > make[2]: *** [/nix/store/9kq4psxj6k5hhaj1lif3379qkfyam32d-linux-6.0.12-dev/lib/modules/6.0.12/source/scripts/Makefile.build:249: /build/source/inode.o] Error 1
       > make[1]: *** [/nix/store/9kq4psxj6k5hhaj1lif3379qkfyam32d-linux-6.0.12-dev/lib/modules/6.0.12/source/Makefile:1852: /build/source] Error 2
       > make[1]: Leaving directory '/nix/store/9kq4psxj6k5hhaj1lif3379qkfyam32d-linux-6.0.12-dev/lib/modules/6.0.12/build'
       > make: *** [Makefile:16: default] Error 2
       For full logs, run 'nix log /nix/store/qjfcs6kvn5s2rpp9s2bmfb8bd46rqv8d-apfs-unstable-2022-08-15-6.0.12.drv'.
error: 1 dependencies of derivation '/nix/store/1br7fa7ck5h0x791wrr10nwv41sinacb-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/szn2i6clzvj4l9bmvjf3xggyngfjb1yc-linux-6.0.12-modules.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206278
