From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rename `meson_0_60` to `meson` and update some packages
Date: Wed, 12 Jan 2022 01:35:55 +0000
Message-ID: <154172.c1010542047@nixpkgs.nixlore.dev>
In-Reply-To: <154172@nixpkgs.nixlore.dev>
References: <154172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154172#issuecomment-1010542047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, by the way, with huge patch failure.

Ah, `hash = "sha256-6p8zJGsfI/AukKUOdeD0HlJvbavwwk8+AOJ6P1q9w1w=";`

```
meson> unpacking source archive /nix/store/w7d0bjwsgz2nkiy4akg3hbqw9jvfwazd-meson-0.61.0.tar.gz
meson> source root is meson-0.61.0
meson> setting SOURCE_DATE_EPOCH to timestamp 1641832169 of file meson-0.61.0/setup.cfg
meson> patching sources
meson> applying patch /nix/store/pza7hhm23l5qlkb633di8mrf67jp9lbr-allow-dirs-outside-of-prefix.patch
meson> patching file mesonbuild/coredata.py
meson> Hunk #1 succeeded at 564 (offset 58 lines).
meson> Hunk #2 succeeded at 575 (offset 58 lines).
meson> applying patch /nix/store/dgh2dydb2886zvcsvafpighm1y6i4n27-more-env-vars.patch
meson> patching file mesonbuild/environment.py
meson> applying patch /nix/store/1y6lfavd1bzbmv77p29aw7xaqn30ql9h-gir-fallback-path.patch
meson> patching file mesonbuild/modules/gnome.py
meson> Hunk #1 succeeded at 1092 with fuzz 1 (offset 169 lines).
meson> applying patch /nix/store/xgqaxd31i95mfnj3i0xqa8x9bd0m1vl9-fix-rpath.patch
meson> patching file mesonbuild/backend/backends.py
meson> Hunk #1 FAILED at 456.
meson> 1 out of 1 hunk FAILED -- saving rejects to file mesonbuild/backend/backends.py.rej
error: builder for '/nix/store/j6skcz8987ds6nwjj0v0ss0gl2nxw5ma-meson-0.61.0.drv' failed with exit code 1;
```
