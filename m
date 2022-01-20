From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Thu, 20 Jan 2022 11:51:00 +0000
Message-ID: <152348.c1017419610@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1017419610
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-darwin` running Monterey completed:
```
error: builder for '/nix/store/hywwzznlra216pfyyyawp92zg1yphq99-libxkbcommon-1.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            1
       > Timeout:            0
       >
       > Full log written to /private/tmp/nix-build-libxkbcommon-1.3.1.drv-0/libxkbcommon-1.3.1/build/meson-logs/testlog.txt
       > FAILED: meson-test
       > /nix/store/1mmpb3lm7zpi7fs9qmcdkycdqhgq6zpa-meson-0.60.3/bin/meson test --no-rebuild --print-errorlogs
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/hywwzznlra216pfyyyawp92zg1yphq99-libxkbcommon-1.3.1.drv'.
error: builder for '/nix/store/snydhfkdazvb2wsgzc0lmwmiavsh6v54-orc-0.4.32.drv' failed with exit code 1;
       last 10 log lines:
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            1
       >
       > Full log written to /private/tmp/nix-build-orc-0.4.32.drv-0/orc-0.4.32/build/meson-logs/testlog.txt
       > FAILED: meson-test
       > /nix/store/1mmpb3lm7zpi7fs9qmcdkycdqhgq6zpa-meson-0.60.3/bin/meson test --no-rebuild --print-errorlogs
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/snydhfkdazvb2wsgzc0lmwmiavsh6v54-orc-0.4.32.drv'.
error: builder for '/nix/store/w4fc7fs9pqgb6l864i80wpxrmc0kdhz6-graphite2-1.3.14.drv' failed with exit code 2;
       last 10 log lines:
       > 84/84 Test #84: vm-test-direct-threading .........   Passed    5.30 sec
       >
       > 99% tests passed, 1 tests failed out of 84
       >
       > Total Test time (real) =   7.12 sec
       >
       > The following tests FAILED:
       >      80 - nametabletest (Timeout)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/w4fc7fs9pqgb6l864i80wpxrmc0kdhz6-graphite2-1.3.14.drv'.
error: 1 dependencies of derivation '/nix/store/3d07x3qyk5avx9pf7qszfyc7di62mrm3-harfbuzz-3.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cq1mhn2slsyk4hwqxamdrrzd2xl5wn41-harfbuzz-3.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w12n5r4yjv60l14g3k7cy1d4yb691dfm-libass-0.15.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aqm543njn1vcvqi1fxn5q4ggrw0jk79h-pango-1.50.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ddqd8ny5xyaclxxp5cdzxd6b70lcklck-gtk+3-3.24.31.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fzr1zyzm51d5xivhahgi9v7hm4yj5x9p-appstream-glib-0.7.18.drv' failed to build
error: 2 dependencies of derivation '/nix/store/a6z2y26si15v0xbrbm97j1gxafmilmcl-gtksourceview-4.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/82cgyxbc0jxm4r45rg2mxg887bd9aydp-libgda-5.2.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7vf5yrrzsy33nk12a512xppml4l5bx6r-libpeas-1.30.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mf392gy6xz8km9fplvx4hbipzjlbljhp-vte-0.64.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qpb8hn5g981shyq0vx6zhl7i4z2w2k7i-vte-0.64.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/47v22hhjl6gw9barqp1ky37vm3rk204s-gst-plugins-base-1.18.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/8xrhx7gl71xc61qfn09ffzgjidmbjd3q-gst-plugins-good-1.18.5.drv' failed to build
error: 3 dependencies of derivation '/nix/store/wpwyy224aph2pp5rkp12xq0lnfh2q664-spice-gtk-0.37.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cr5yvr22c65836qjk2zfca3lc6i0gswn-gtk-vnc-1.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kxn00fi9rffaadx8zdhnbf9xcvqrqy5j-ffmpeg-4.4.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qzfx6mnf6zg9sblsczdhn56zhz400f9y-opencv-4.5.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8swp13fv34bs6r7myp3i60x9nmrl9yqc-librsvg-2.52.4.drv' failed to build
error: 6 dependencies of derivation '/nix/store/9rly96nb7bxy6kc06wgszcd5bwslmrfn-gst-plugins-bad-1.18.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zd2czd7z34bz3b287pbrfnfpfpm4ad7y-hook.drv' failed to build
error: 4 dependencies of derivation '/nix/store/jkxkmi7pl5y18pq57xl4wnx3ynzw6p6z-germinal-26.drv' failed to build
error: 9 dependencies of derivation '/nix/store/i4ill45ha4cd5163n66p13s2p745q32j-gtkd-3.9.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/naqfy3iagfqbpw6z25bh74irl5a30ckg-termite-15.drv' failed to build
error: 6 dependencies of derivation '/nix/store/45fz9035rw0bv1sr2cfdqbck4d3504bv-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/152348

2 packages marked as broken and skipped:
mate.mate-terminal virt-manager-qt

6 packages failed to build:
germinal gtk-vnc gtkd spice-gtk termite vte

5 packages built:
libosinfo libvirt-glib osinfo-db osinfo-db-tools usbredir

error: build log of '/nix/store/jkxkmi7pl5y18pq57xl4wnx3ynzw6p6z-germinal-26.drv' is not available
error: build log of '/nix/store/xmml809msi8i27gsq230aq5qn60ibc10-germinal-26' is not available
error: build log of '/nix/store/cr5yvr22c65836qjk2zfca3lc6i0gswn-gtk-vnc-1.3.0.drv' is not available
error: build log of '/nix/store/1if87v487jg7f7yxcisz25y1mij63mzk-gtk-vnc-1.3.0' is not available
error: build log of '/nix/store/i4ill45ha4cd5163n66p13s2p745q32j-gtkd-3.9.0.drv' is not available
error: build log of '/nix/store/h555irl2yqzmgr1j06lhpj06345hd8vc-gtkd-3.9.0' is not available
```
