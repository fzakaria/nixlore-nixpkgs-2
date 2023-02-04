From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu fails to build on darwin
Date: Sat, 04 Feb 2023 12:58:49 +0000
Message-ID: <214545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214545
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs a13e71c8e6e95c2c8d53302a13b92727caf3ab16

```
error: builder for '/nix/store/2rbv1ig09fr15iqxm3jzsmq785ycj89k-ncdu-2.2.2.drv' failed with exit code 2;
       last 10 log lines:
       >
       > /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/src/ncurses_refs.c:1:1: error: unable to build C object: clang exited with code 1
       > /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/src/model.zig:39:37: error: expected '{', found '('
       >     pub const Packed = packed struct(u64) {
       >                                     ^
       > ncdu...The following command exited with error code 1:
       > /nix/store/vfz2c7lgk9bb6ysadrd7wpz8qf3kln3a-zig-0.9.1/bin/zig build-exe /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/src/main.zig /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/src/ncurses_refs.c -lc -lncursesw -OReleaseSafe --cache-dir /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/zig-cache --global-cache-dir /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/Cache/zig --name ncdu -target native-native -mcpu x86_64 --enable-cache
       > error: the following build command failed with exit code 1:
       > /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/zig-cache/o/474d0dfff458481b99da3016f54c952e/build /nix/store/vfz2c7lgk9bb6ysadrd7wpz8qf3kln3a-zig-0.9.1/bin/zig /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2 /private/tmp/nix-build-ncdu-2.2.2.drv-0/ncdu-2.2.2/zig-cache Cache/zig -Drelease-safe -Dcpu=baseline
       > make: *** [Makefile:15: release] Error 1
       For full logs, run 'nix log /nix/store/2rbv1ig09fr15iqxm3jzsmq785ycj89k-ncdu-2.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/xi33vkwmibfh9ckpd986m9nwzvrab1k1-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a72yyrdq1mxynl5sm8sxm3qsh7h1sy8q-darwin-system-23.05.20230204.a13e71c+darwin4.87b9d09.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214545
