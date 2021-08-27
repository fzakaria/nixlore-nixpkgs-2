From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Fri, 27 Aug 2021 21:20:42 +0000
Message-ID: <135877.c907482865@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907482865
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/11f0an2dm41r70lppcrzb1pm9ab5s1pr-qemu-6.1.0.drv' failed with exit code 1; last 10 log lines:
  clang -Ilibcommon.fa.p -I../capstone/include/capstone -I../dtc/libfdt -I../slirp -I../slirp/src -I. -Iqapi -Itrace -Iui -Iui/shader -I/nix/store/iyspkam85wgkbnhdfv7xwqyz2k9jrh3x-pixman-0.38.4/include/pixman-1 -I/nix/store/2d4hr4h6blqk2cz64j0sy5b3dyz941wd-zlib-1.2.11-dev/include -I/nix/store/6paaxpg9jyd96s4cg20n9ybfa18hf5h2-libpng-apng-1.6.37-dev/include/libpng16 -I/nix/store/8j9izkc6wm9ixq4vzfav2xxq7yc40f61-libjpeg-turbo-2.1.0-dev/include -I/nix/store/nsgamwa0azmj1w3x5w1h8c35rqdxiddy-gnutls-3.7.2-dev/include -I/nix/store/xzblkbdm8b9mnpf6zj1rzqhjyxx5c57c-glib-2.68.3-dev/include -I/nix/store/xzblkbdm8b9mnpf6zj1rzqhjyxx5c57c-glib-2.68.3-dev/include/glib-2.0 -I/nix/store/rhh9blnyck3w78q5mkz5cnvhcbj8m5mb-glib-2.68.3/lib/glib-2.0/include -I/nix/store/xzblkbdm8b9mnpf6zj1rzqhjyxx5c57c-glib-2.68.3-dev/include/gio-unix-2.0 -I/nix/store/ca1d9jkz8xhd39r5lkxpjp2qrvr4p0xd-libcacard-2.7.0/include/cacard -I/nix/store/8p6mwzvkjq7jxmrfj2d431i8ddkfka05-ncurses-6.2-dev/include -Xclang -fcolor-diagnostics -pipe -Wall -Winvalid-pch -O2 -g -iquote . -iquote /private/tmp/nix-build-qemu-6.1.0.drv-0/qemu-6.1.0 -iquote /private/tmp/nix-build-qemu-6.1.0.drv-0/qemu-6.1.0/include -iquote /private/tmp/nix-build-qemu-6.1.0.drv-0/qemu-6.1.0/disas/libvixl -iquote /private/tmp/nix-build-qemu-6.1.0.drv-0/qemu-6.1.0/tcg/i386 -m64 -mcx16 -DOS_OBJECT_USE_OBJC=0 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wstrict-prototypes -Wredundant-decls -Wundef -Wwrite-strings -Wmissing-prototypes -fno-strict-aliasing -fno-common -fwrapv -Wold-style-definition -Wtype-limits -Wformat-security -Wformat-y2k -Winit-self -Wignored-qualifiers -Wempty-body -Wnested-externs -Wendif-labels -Wexpansion-to-defined -Wno-initializer-overrides -Wno-missing-include-dirs -Wno-shift-negative-value -Wno-string-plus-int -Wno-typedef-redefinition -Wno-tautological-type-limit-compare -Wno-missing-braces -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -MD -MQ libcommon.fa.p/ui_cocoa.m.o -MF libcommon.fa.p/ui_cocoa.m.o.d -o libcommon.fa.p/ui_cocoa.m.o -c ../ui/cocoa.m
  clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
  ../ui/cocoa.m:1766:52: error: no type or protocol named 'NSPasteboardTypeOwner'
  @interface QemuCocoaPasteboardTypeOwner : NSObject<NSPasteboardTypeOwner>
                                                     ^
  ../ui/cocoa.m:1771:63: error: expected a type
  - (void)pasteboard:(NSPasteboard *)sender provideDataForType:(NSPasteboardType)type
                                                                ^
  2 errors generated.
  ninja: build stopped: subcommand failed.
```
