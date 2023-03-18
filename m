From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: entangle
Date: Sat, 18 Mar 2023 23:21:06 +0000
Message-ID: <221918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221918
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build a system with entangle installed

### Build log

```
error: builder for '/nix/store/rcvxs7aihh4fcx47cjk36vr5pgi11syp-entangle-3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency gdk-pixbuf-2.0 found: NO
       >
       > meson.build:38:0: ERROR: Dependency lookup for gdk-pixbuf-2.0 with method 'pkgconfig' failed: Could not generate cargs for gdk-pixbuf-2.0:
       > Package libdeflate was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `libdeflate.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'libdeflate', required by 'libtiff-4', not found
       >
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/rcvxs7aihh4fcx47cjk36vr5pgi11syp-entangle-3.0.drv'.
```

### Additional context

Possibly related to #216181?

### Notify maintainers

@ShamrockLee 

### Metadata

Using nixpkgs commit 7067edc68c0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221918
