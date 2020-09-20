From: "cohomology" <cohomology@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 19:22:21 +0000
Message-ID: <98341.c695825356@nixpkgs.nixlore.dev>
In-Reply-To: <98341@nixpkgs.nixlore.dev>
References: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341#issuecomment-695825356
X-GitHub-Login: cohomology
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace : In my `/nix/store/10vkxyyap1spqphd73w198y3ig8120mb-harfbuzz-2.6.4-dev` there is no `gir` file. How did you get that?

I have the following files in there:
```
./nix-support/propagated-build-inputs
./include/harfbuzz/hb-blob.h
./include/harfbuzz/hb-face.h
./include/harfbuzz/hb-font.h
./include/harfbuzz/hb-common.h
./include/harfbuzz/hb-aat-layout.h
./include/harfbuzz/hb-ot-shape.h
./include/harfbuzz/hb-unicode.h
./include/harfbuzz/hb.h
./include/harfbuzz/hb-subset.h
./include/harfbuzz/hb-ot-color.h
./include/harfbuzz/hb-aat.h
./include/harfbuzz/hb-version.h
./include/harfbuzz/hb-ot-var.h
./include/harfbuzz/hb-graphite2.h
./include/harfbuzz/hb-shape.h
./include/harfbuzz/hb-ft.h
./include/harfbuzz/hb-map.h
./include/harfbuzz/hb-shape-plan.h
./include/harfbuzz/hb-set.h
./include/harfbuzz/hb-ot-font.h
./include/harfbuzz/hb-buffer.h
./include/harfbuzz/hb-ot-layout.h
./include/harfbuzz/hb-ot-name.h
./include/harfbuzz/hb-ot.h
./include/harfbuzz/hb-glib.h
./include/harfbuzz/hb-ot-deprecated.h
./include/harfbuzz/hb-ot-math.h
./include/harfbuzz/hb-ot-meta.h
./include/harfbuzz/hb-deprecated.h
./include/harfbuzz/hb-ot-metrics.h
./bin/hb-ot-shape-closure
./bin/hb-shape
./bin/hb-view
./bin/hb-subset
./lib/cmake/harfbuzz/harfbuzz-config.cmake
./lib/pkgconfig/harfbuzz-subset.pc
./lib/pkgconfig/harfbuzz.pc
```
