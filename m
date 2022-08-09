From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Tue, 09 Aug 2022 18:01:51 +0000
Message-ID: <185808.c1209702529@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1209702529
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add my two cents:

It is not failing for me, it is just not going anywhere. After more than 12 hours, there is still the following process eating a single core of my CPU.

```
/nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/as -I /nix/store/wxsyxbr2nr2dccw5gsc5xabkjv00g9q7-dbus-1.14.0-dev/include/dbus-1.0 -I /nix/store/0zs6d6hkmb8z32z2q8f60qv0hx39ql66-dbus-1.14.0-lib/lib/dbus-1.0/include -I /build/source/src -I /build/source/build/src/platform -I /build/source/tests -I /build/source/build/src/libslic3r -I /build/source/src/libnest2d/include -I /build/source/src/miniz -I /build/source/src/glu-libtess/include -I /build/source/src/qhull/src --gdwarf-5 --64 --compress-debug-sections -o CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.o /build/cchQACR0.s
```
