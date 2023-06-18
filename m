From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zenity (cross-compilation to aarch64-linux)
Date: Sun, 18 Jun 2023 15:22:18 +0000
Message-ID: <238440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238440
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Build log

```
[27/160] Compiling C object src/zenity.p/meson-generated_.._zenity-tree-column-view-enums.c.o
FAILED: src/zenity.p/meson-generated_.._zenity-tree-column-view-enums.c.o 
aarch64-unknown-linux-gnu-gcc -Isrc/zenity.p -Isrc -I../src -I. -I.. -I/nix/store/73b47hm94jn64ijyck2j5rjwh8bpd956-glib-aarch64-unknown-linux-gnu-2.76.2-dev/include -I/nix/store/73b47hm94jn64>
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mfpmath=sse'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-msse'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-msse2'
[28/160] Compiling C object src/zenity.p/meson-generated_.._zenity-resources.c.o
FAILED: src/zenity.p/meson-generated_.._zenity-resources.c.o 
aarch64-unknown-linux-gnu-gcc -Isrc/zenity.p -Isrc -I../src -I. -I.. -I/nix/store/73b47hm94jn64ijyck2j5rjwh8bpd956-glib-aarch64-unknown-linux-gnu-2.76.2-dev/include -I/nix/store/73b47hm94jn64>
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mfpmath=sse'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-msse'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-msse2'
[29/160] Compiling C object src/zenity.p/about.c.o
FAILED: src/zenity.p/about.c.o 
aarch64-unknown-linux-gnu-gcc -Isrc/zenity.p -Isrc -I../src -I. -I.. -I/nix/store/73b47hm94jn64ijyck2j5rjwh8bpd956-glib-aarch64-unknown-linux-gnu-2.76.2-dev/include -I/nix/store/73b47hm94jn64>
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mfpmath=sse'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-msse'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-msse2'
```

### Metadata


Appear on nixpkgs nixos-23.05 branch (a7adeadc7d4033048592fac7c87ca888d2a99d31 revision)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238440
