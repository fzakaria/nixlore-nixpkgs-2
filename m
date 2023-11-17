From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 17 Nov 2023 19:57:52 +0000
Message-ID: <247766.c1817006818@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1817006818
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/48d0vhs7m5vi13d2lgh676gavpa9acjs-libwacom-2.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            1
       > Timeout:            1
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       > FAILED: meson-internal__test
       > /nix/store/28n2slf3aywriygzkn1mwpaydag1xmkq-meson-1.2.0/bin/meson test --no-rebuild --print-errorlogs
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/48d0vhs7m5vi13d2lgh676gavpa9acjs-libwacom-2.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/2ja4yy529p0xdb6qmhnilalg1iasxxj1-gnome-control-center-45.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rngny6g3js8gsqrhmhi1w2ikf2xljajf-gnome-settings-daemon-45.0.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-gtk+-2.24.33.drv-0': Directory not empty
error: 1 dependencies of derivation '/nix/store/3d7i9xp5d6c4chad932rff4cbvbp8yja-libinput-1.24.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hyliismjl835dk8ydcylp3i44s2hxzcs-mutter-45.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1kkljaq4g97k7h0xirqrsz47kwv8bh8n-gnome-session-45.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cm7qzykpi8w5is2mjdqzi2n6i4pm12ay-gnome-shell-45.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pm67ll6yhrf5x98cc4k8g9s5fn138h5i-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/855vvrvbc97zp216ga7ld57g5yysgc4l-qtbase-5.15.10.drv' failed to build
building '/nix/store/0f2ichnkhwr9ncfs4r3naln7pf70v4p0-sane-backends-1.2.1.drv'...
building '/nix/store/rrsx03lxifmqlv0nq4s1hgmqyl13dpq1-switcheroo-control-2.6.drv'...
error: 1 dependencies of derivation '/nix/store/8b05gq6knsfzdr41c5f0qb65x6zzm6w6-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-graphviz-8.1.0.drv-5/source/plugin': Directory not empty
building '/nix/store/hxm908jh30h00fcfzhk6lvnwxcqfiain-umockdev-0.17.18.drv'...
building '/nix/store/2z308s8zczw2s3wnp82c3r3sbypzp8x1-wayland-1.22.0.drv'...
building '/nix/store/726qid1r3j50qrpll632xzyrffn32y8i-wayland-1.22.0.drv'...
building '/nix/store/0skpaycy4i993h2wrcnvnj2vgd208hx1-webp-pixbuf-loader-0.2.2.drv'...
error: 1 dependencies of derivation '/nix/store/9xb9pzavbal1l2qv51g491ii3kvksyg1-xf86-input-libinput-1.3.0.drv' failed to build
building '/nix/store/szgvljbf63mivlfxkxxbgsxh7f9hwwnm-xvfb-run-1+g87f6705.drv'...
error (ignored): error: cannot unlink '/tmp/nix-build-wayland-1.22.0.drv-0': Directory not empty
error: 1 dependencies of derivation '/nix/store/gkbk7py7n6a8313gi9lrp473bsa93lj1-nixos-system-nixos-23.11.20231117.80e1bd9.drv' failed to build 
```
receiving this error when using  "With flakes, nix flake update --override-input nixpkgs github:NixOS/nixpkgs/gnome" 
what am I doing wrong?
