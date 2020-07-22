From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Qtile
Date: Wed, 22 Jul 2020 02:17:47 +0000
Message-ID: <93617.c662202133@nixpkgs.nixlore.dev>
In-Reply-To: <93617@nixpkgs.nixlore.dev>
References: <93617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93617#issuecomment-662202133
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0001 needs to be updated because a file moved, otherwise the actual patch lines seem to be roughly the same, no new '.so' files by grep;
```
$ grep -irE '(\.so")|(\.so\.)'
docs/manual/hacking.rst:    AttributeError: cffi library 'libcairo.so.2' has no function, constant or global variable named 'cairo_xcb_surface_create'
Binary file .git/objects/pack/pack-16e7925aa9dfc4581db149d6aa621ce529eca2ea.pack matches
libqtile/backend/x11/xcursors.py:            xcursor = ffi.dlopen('libxcb-cursor.so.0')
libqtile/pangocffi.py:gobject = ffi.dlopen('libgobject-2.0.so.0')
libqtile/pangocffi.py:pango = ffi.dlopen('libpango-1.0.so.0')
libqtile/pangocffi.py:pangocairo = ffi.dlopen('libpangocairo-1.0.so.0')
```

0003 also is just a move.

Not sure yet whats up with 0002.
