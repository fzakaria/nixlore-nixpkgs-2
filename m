From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antiword, html-xml-utils, libpagemaker, libqxp and 6 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:45:59 +0000
Message-ID: <601308.c7669990749@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308#issuecomment-7669990749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601308`
Commit: [`b631d14945193b73128a171e9d121015578b4423`](https://github.com/NixOS/nixpkgs/commit/b631d14945193b73128a171e9d121015578b4423) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b631d14945193b73128a171e9d121015578b4423..pull/601308/head))
Merge: [`9e3a920c5f6f0ef90a4278cf5096d012ace5543c`](https://github.com/NixOS/nixpkgs/commit/9e3a920c5f6f0ef90a4278cf5096d012ace5543c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48981591119/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hjbjq32srp3y564rf17fz1ph9rv0pqw-libvisio2svg-0.5.8 \
  /nix/store/9565z4q9bg0w96gd1nifia4zw24anmyl-wv2-0.4.2 \
  /nix/store/z9xw8sxfg8z1cynphc7j3dfb6nl44i0w-groff-1.24.2 \
  /nix/store/ap8m0rjh633hmrk9n2phag1rc3ym1l2l-uni2ascii-4.20 \
  /nix/store/91kqnsdm153c460cmbskdbxyzbl2dx0m-cups-brother-hl3170cdw-1.1.4-0 \
  /nix/store/0h7vj2y1bi8i7b0cvn0xgz7jzrzrnr9z-psutils-17 \
  /nix/store/674vbqlzlk0wxkgjy4fjvclmgn9ayrl6-recoll-krunner-1.43.9 \
  /nix/store/9h1zz0zl8xpx406mgd482vwxchvpl0iz-foomatic-db-ppds-0-unstable-2026-12-08 \
  /nix/store/znzsld81041c9nviy2s6hi19vbshv5va-scribus-1.7.3 \
  /nix/store/0fvwgg9gs81jvd1kmjnfz06qnnmzy482-libwmf-0.2.16 \
  /nix/store/yhg5slyms206n5i0njkhc1lrp082ksrd-gmic-qt-gimp-3.5.0 \
  /nix/store/hrm48h86avd77h31417s7pm8whs5ycax-mfc5890cncupswrapper-1.1.2-2 \
  /nix/store/ynqsgz4si3hj01qns9pbxxgijr5144x5-wv-1.2.9 \
  /nix/store/gk44g3dvvxzzlaw9v189pgg98sm3lyz2-recoll-kio-1.43.9 \
  /nix/store/mfdwscjbfkfxnc4khivzw9sjynyn7g19-autotrace-0.31.11 \
  /nix/store/7qnmh4w5smiaq5frzbg6qdyn7q0jdmfc-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/hqdkkz510i1cqmi914ahrv2f18lzl4yv-xapp-thumbnailers-1.2.10 \
  /nix/store/3kkky7j0c3i72j5z3xjm96f07cyalarb-libwmf-0.2.16-dev \
  /nix/store/v1xk2d2zfjyygjrcqk73azjpsaj0k3sx-epson-alc1100-1.2-0 \
  /nix/store/b34nhpwkd4rqa6k7amvab8qz4iwxxw88-mfc9140cdncupswrapper-1.1.4-0 \
  /nix/store/w2xkwnb3xr11ah7akrcqchcy61jaf2pr-gimp-plugin-resynthesizer-3.0 \
  /nix/store/fniasfcnv0vlm0k49smhkgsvq3sjn0y5-gimp-plugin-Lightning-0-unstable-2017-08-25 \
  /nix/store/gqiixba5f17zvzyxp20mbyzx2r9q4f96-groff-1.24.2-man \
  /nix/store/vy4lc9rk4fz8hj5f2hlv0lh9bmkiii45-gimp-3.2.8-man \
  /nix/store/x3np5x8mrxndx7f1y97xjs1gp796dnr6-libpagemaker-0.0.4 \
  /nix/store/1bj6lznbb1q6mpskfy1lkhq2n7jbcppj-foomatic-db-ppds-0-unstable-2026-12-08 \
  /nix/store/xcc6lqxcxyzplcbpgjaj06pjwjhz6wzy-groff-1.24.2-perl \
  /nix/store/a9kwfgnp8dfrfpps3agixwz40rhm2x2p-earlybird-4.6.1 \
  /nix/store/xmkxdqbch6fnw2fqfpxiwqg8hsc4lldz-gimp-3.2.8 \
  /nix/store/926r5a1gcawygbjmnjv611a02pgnr4b2-mfc465cncupswrapper-1.0.1-1 \
  /nix/store/q9iz9n3x3vvzw81ar4jwxq4jsrgim8i2-gimp-3.2.8-dev \
  /nix/store/4g7i13d10fxyb38hy2dns5nvmihg3a55-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/1cqxcl52n1njnh6ygwllz8yg0mhy51sa-abiword-3.0.8 \
  /nix/store/f0zqk18fdl0sgg4ddk2xff98rjn1j3yw-antiword-0.37-unstable-2026-06-03 \
  /nix/store/xdbg2kmlq12lrki0pfj904g8k1pfw2kj-html-xml-utils-8.7 \
  /nix/store/0rq422gjgb71vln6l2sn8bdbq5i4kx7q-libqxp-0.0.3 \
  /nix/store/dlanjv54aj87q2jaah9blfdk88by30xk-pstoedit-4.3-dev \
  /nix/store/011xcy9cfffs0h2vihmcd3f4hrr7rskq-pstoedit-4.3 \
  /nix/store/cmz5hl3k3yvkg87p9wlbwhnl1bg5361s-recoll-1.43.9 \
  /nix/store/l5d46ya3207771yzwmfyjx03rgjpp9mv-recoll-1.43.9 \
  /nix/store/pqdqnhx7m7dr6cd5rfi383iv06d26jif-cups-brother-hl3150cdn-1.1.4-0 \
  /nix/store/3c9d2l6nv0z2k7rccng8id2yvmkms6mg-groff-1.24.2-doc \
  /nix/store/d2m7k19q1pn893lz8l2is6s3hgaji8rm-gimp-3.2.8-devdoc \
  /nix/store/f0jvngi1svx0xiq27sdmbfs59b9h25lv-groff-1.24.2-info \
  /nix/store/w7qmhz7y11i2kahp9lpj4yfivx3zm43a-gimp-with-plugins-3.2.8 \
  /nix/store/nm385gxzv6hg8n1n1c5asj41c5ycgvda-recoll-1.43.9 \
  /nix/store/vy4lc9rk4fz8hj5f2hlv0lh9bmkiii45-gimp-3.2.8-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/534zzjbvcn3ngd253mf250rkz7rydcrg-recoll-1.43.9 \
  /nix/store/vwkcs7971qhq2pc5zvsx4rdyig1s6h4b-recoll-krunner-1.43.9 \
  /nix/store/c8nmmf06fqazwxwrnxk12np0bznvb1gx-pstoedit-4.3-dev \
  /nix/store/mfl5q5akkrgravvr1wlwpk8xlw1a2hzi-gimp-with-plugins-3.2.8 \
  /nix/store/gsj0cy0z6gvhlnqm2gj0yqb3w07ch1hz-gimp-3.2.8-devdoc \
  /nix/store/yw6m6bpvj5inq28zjkbbdflmf3dv0xg9-groff-1.24.2 \
  /nix/store/7lsvsci2rawa75q4yimrj4g8slmgyd50-libwmf-0.2.16-dev \
  /nix/store/aj540nf58mq65i8bgz89kpxskaygvp4j-groff-1.24.2-perl \
  /nix/store/f87iadic6ydw127hb1bnh5k4g5i716sd-libvisio2svg-0.5.8 \
  /nix/store/hlmrcm64iad2kpj6kqkfxsk77519m4j4-foomatic-db-ppds-0-unstable-2026-12-08 \
  /nix/store/4zx55wb4hxib2k4n99db0yq73nncbb5w-libpagemaker-0.0.4 \
  /nix/store/vnzqdc9rd76ba7bpxiksmx2j9c0wgxs8-recoll-1.43.9 \
  /nix/store/0z207ajv5vkg18l9i4l4rgjmp1ndcnag-recoll-kio-1.43.9 \
  /nix/store/yvhb246z1hbi0ncs16a7kkl5lyyfw43i-antiword-0.37-unstable-2026-06-03 \
  /nix/store/z48ccqgdlqsc62c9bfxd7jxnns6cilw7-scribus-1.7.3 \
  /nix/store/8gdhcnkjrjxmgiljyxfjrbyhpsdqc3p0-psutils-17 \
  /nix/store/z85zkzwwafgk6v60x8hd710s7npzw0ij-wv-1.2.9 \
  /nix/store/yaiwjmyx1csszj64v2161w8ia45dd46l-recoll-1.43.9 \
  /nix/store/mkkv93d2z3phy4a2y7jhmwxc2152mqgq-groff-1.24.2-doc \
  /nix/store/cria33h3sjdii84812npqdbvhz3vczid-pstoedit-4.3 \
  /nix/store/d0d7rjc0p1kiwrsvksa957qvqamljwij-gimp-3.2.8 \
  /nix/store/xgl3ca911ms5qpz0fq0n6pwjvdswrp10-groff-1.24.2-info \
  /nix/store/zlqggbq88r55bl6iirxsyna05vm3ap51-gimp-plugin-resynthesizer-3.0 \
  /nix/store/mrbdafrjx518mgrjavkhjbwkwaym27vx-xapp-thumbnailers-1.2.10 \
  /nix/store/90pidjl1ryam9cdflw7wsamx2z13j3bv-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/lbzb82bgqyc6077khv77d685bcvbjc8z-libqxp-0.0.3 \
  /nix/store/m2zbishw5qhfql8br6h57a9da25qshz3-autotrace-0.31.11 \
  /nix/store/lbi0gm89c7ih4rfzngridwi5kidclq1i-gimp-3.2.8-man \
  /nix/store/lbi0gm89c7ih4rfzngridwi5kidclq1i-gimp-3.2.8-man \
  /nix/store/r55cr3s7w5j7jimhqiz8cv2z6dx0adyl-gmic-qt-gimp-3.5.0 \
  /nix/store/50k7jmz9xhz6vy0id6cxqqjqqs69snwb-libwmf-0.2.16 \
  /nix/store/iy1rsiad29d25z1h93pn44r8bspbpr5i-uni2ascii-4.20 \
  /nix/store/bv48gnmya84dxmqzm825wkg83c8fp7np-wv2-0.4.2 \
  /nix/store/3yh22gh06vz7bbmd44zm7dd472lxi4as-groff-1.24.2-man \
  /nix/store/jkag90mdwb3jn9cfggg5gal5q9l8sdis-html-xml-utils-8.7 \
  /nix/store/wi784rx4prlv21h1ns4bny7ppkry650b-earlybird-4.6.1 \
  /nix/store/cq3nc34wg2k6n1qymnkswxjv7rhfz0yr-gimp-3.2.8-dev \
  /nix/store/p95xdap652hj2q8ch7x2ysb4cb11cysr-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/q20zwrf9vf46xc70zsra17l971fv2qzp-gimp-plugin-Lightning-0-unstable-2017-08-25 \
  /nix/store/260bdlnw7pi4jrzgf2a6j2mhwkm7r55c-foomatic-db-ppds-0-unstable-2026-12-08 \
  /nix/store/gh8p5mxfr3rqbvkniqlqvwbd75n18688-abiword-3.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/712yrbq28fg2f3krzwkvb7illn4cshfi-groff-1.24.2-doc \
  /nix/store/jwnwl29xd4kq3k0qbrpnx432dgh7ngwp-libwmf-0.2.16 \
  /nix/store/v3jzjzy8ay4ydqi9prm7d52aahfzmy2b-groff-1.24.2-info \
  /nix/store/mzs0qcf8556dvnyswc17c8qj3saq9cf0-uni2ascii-4.20 \
  /nix/store/jmlhi0va9k99nrgj4wvlmsk2vizybsxg-html-xml-utils-8.7 \
  /nix/store/x109fjg13clrmf68pbb3dzprqxhgs0q8-autotrace-0.31.11 \
  /nix/store/7d58sq4f54qndhlp68xg3z18yf1qhkiq-libqxp-0.0.3 \
  /nix/store/jqz8kr7zysvskzk0131d7qr4iskgf1s5-psutils-17 \
  /nix/store/yc6ayzar25nm0kmsbhakc5r17z7m665p-libpagemaker-0.0.4 \
  /nix/store/wbr7qrkn0kq9zr8xwd33m87fqinpzpca-pstoedit-4.3-dev \
  /nix/store/313gj4bgi71699qyyh2rlhl11w9s4hs9-groff-1.24.2-perl \
  /nix/store/3442wir6ziyxck7gb2zywp74r3pfw6yp-antiword-0.37-unstable-2026-06-03 \
  /nix/store/hrr1n36ddpnbvibgbainx5ksfnn09wgi-groff-1.24.2-man \
  /nix/store/4gyjj5w9g14lnwm8nv54nq8bn15a11v1-wv2-0.4.2 \
  /nix/store/6mi2n2k5rzqwylzmisfrk4c4ns675xv0-wv-1.2.9 \
  /nix/store/v8dy1fssvmcgcha7fb44dlglfmkcpyfc-groff-1.24.2 \
  /nix/store/3dsas48mxigq53xc6nwaja204rkdbbjg-pstoedit-4.3 \
  /nix/store/awz6ljyqya0bchsnbvpsfpng3d1j1s0d-earlybird-4.6.1 \
  /nix/store/vk1s24r6mp4icyysjf0l0w232na46rdg-libwmf-0.2.16-dev
```
---
### `x86_64-linux`

  :white_check_mark: 36 packages built:

- antiword
- autotrace
- cups-brother-hl3170cdw
- cups-brother-hl3150cdn
- epson-alc1100
- earlybird
- foomatic-db-ppds-withNonfreeDb
- foomatic-db-ppds
- abiword
- gimp (gimpPlugins.gimp)
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- groff-full
- html-xml-utils
- libpagemaker
- libqxp
- libvisio2svg
- libwmf
- mfc465cncupswrapper
- mfc5890cncupswrapper
- mfc9140cdncupswrapper
- pstoedit
- psutils
- gimpPlugins.gmic
- gimp-with-plugins
- python313Packages.recoll
- recoll (python314Packages.recoll)
- recoll-nox
- scribus
- sla2pdf
- uni2ascii
- wv
- wv2
- xapp-thumbnailers
- recoll-kio
- recoll-krunner

---
### `aarch64-linux`

  :white_check_mark: 30 packages built:

- antiword
- earlybird
- autotrace
- foomatic-db-ppds-withNonfreeDb
- foomatic-db-ppds
- gimp (gimpPlugins.gimp)
- abiword
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimpPlugins.gmic
- gimp-with-plugins
- libpagemaker
- libqxp
- libvisio2svg
- libwmf
- pstoedit
- psutils
- html-xml-utils
- groff-full
- python313Packages.recoll
- recoll (python314Packages.recoll)
- recoll-nox
- scribus
- sla2pdf
- uni2ascii
- wv
- wv2
- xapp-thumbnailers
- recoll-kio
- recoll-krunner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- antiword
- autotrace
- earlybird
- groff-full
- html-xml-utils
- libpagemaker
- libqxp
- libwmf
- pstoedit
- psutils
- uni2ascii
- wv
- wv2
