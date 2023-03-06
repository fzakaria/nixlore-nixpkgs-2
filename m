From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Mon, 06 Mar 2023 17:39:52 +0000
Message-ID: <218143.c1456610692@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1456610692
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libadwaita test fails

```
15/40 test-carousel                         FAIL            0.27s   killed by signal 5 SIGTRAP
>>> G_TEST_BUILDDIR=/build/source/build/tests G_DEBUG=gc-friendly,fatal-warnings PYTHONDONTWRITEBYTECODE=yes LD_LIBRARY_PATH=/build/source/build/src GSETTINGS_BACKEND=memory MALLOC_PERTURB_=31 G_TEST_SRCDIR=/build/source/tests GTK_A11Y=none MALLOC_CHECK_=2 /build/source/build/tests/test-carousel
 ✀  
stdout:
TAP version 13
# random seed: R02S1f7f3d2a89b0847e97f831632130342f
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation memory (GMemorySettingsBackend) for ?gsettings-backend?
1..7
# Start of Adwaita tests
# Start of Carousel tests
stderr:

(/build/source/build/tests/test-carousel:1651): Gtk-CRITICAL **: 17:31:55.163: Allocation height too small. Tried to allocate 0x0, but GtkLabel 0x5555555f87e0 needs at least 0x16.
```

Edit(bobby285271): 71bf531c0a9bb4bfb729a1936b4c2350b89644dc hopefully helps
