From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.82.1 -> 1.82.2
Date: Tue, 19 Sep 2023 00:29:17 +0000
Message-ID: <255989.c1724660118@nixpkgs.nixlore.dev>
In-Reply-To: <255989@nixpkgs.nixlore.dev>
References: <255989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255989#issuecomment-1724660118
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/98xx6yh6z0x5mz6c77b1n8q9kn92zkns-VSCode_1.82.2_linux-x64.tar.gz.drv
  /nix/store/jfv1kavm2rajlyf7zz0izqf5jqdx250j-code-url-handler.desktop.drv
  /nix/store/mssiwx1s4h54qxb6fnyqss076xjapgxn-code.desktop.drv
  /nix/store/hnfs7ligxqgfp5637n7a824jz8vcfy2m-vscode-1.82.2.drv
these 224 paths will be fetched (97.94 MiB download, 559.55 MiB unpacked):
  /nix/store/f4isky6zdbbb899chac6vhxhza9xzqaq-alsa-lib-1.2.9
  /nix/store/9lhfjj5x77m9s1j15jr9fcn9lpfwi9fl-alsa-lib-1.2.9-dev
  /nix/store/yp579zn897vg3psdsyprnhm6w2rvshv0-alsa-topology-conf-1.2.5.1
  /nix/store/64xks98xb2jm53gvv0ykbzf19ch1gpz5-alsa-ucm-conf-1.2.9
  /nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3
  /nix/store/aq1y5a7x6k1zmr4kn27fdkv86qnrvkxw-at-spi2-core-2.48.3-dev
  /nix/store/j9kfab63mcjd5qsk4b6cpapni4nllvs3-attr-2.5.1-bin
  /nix/store/xzzfs1s7zdvi7iwq1mhbpz2gyivpmnd2-attr-2.5.1-dev
  /nix/store/36hyvh6rd13ihlyzyfsjifdsiq39h89z-audit-3.1.2
  /nix/store/c2hsi5zwgvm0zcs9izp85xqac360cli0-auto-patchelf-hook
  /nix/store/rh4z0gl3dgdapx3vl9d8ngncjzg2yrc9-avahi-0.8
  /nix/store/kjw72ar93v76b2f5lbffdszg34c3cjrz-binutils-wrapper-2.40
  /nix/store/gklfy3bdws36icmbm5paybnn47dqc7n5-bzip2-1.0.8-dev
  /nix/store/hjic5yz9kb4h6dw2avw504z5j3fxgmjx-cairo-1.16.0
  /nix/store/ppaay3zm48dh5hwf3z3g6g8kwg6jfb1g-cairo-1.16.0-dev
  /nix/store/39mp2wklnc3cmrknfr0smbdldfrv71wc-cryptsetup-2.6.1
  /nix/store/9bn1s410yysh0l9wgfdi5p3p7w49sp50-cups-2.4.6
  /nix/store/lwm2vf4i6zqpm7vzkc27i2bk04mpq6sa-cups-2.4.6-dev
  /nix/store/1xiddaix84wwfjcxfdsdcm8whacw3sgs-cups-2.4.6-lib
  /nix/store/wgg0rx5n1pn9191dq88hga54sk0b3y56-curl-8.2.1
  /nix/store/g94vm9hncx638hmigkcldbqndxvy3zll-curl-8.2.1-bin
  /nix/store/68gryaj4zkh9875mlnqzc2z57liv40v2-curl-8.2.1-dev
  /nix/store/v6kfc476jvdakfmcx6wfjkm0zhfb45l1-curl-8.2.1-man
  /nix/store/rlfcrfv8xqx5fabq83blca8vrx7yn7qx-db-4.8.30
  /nix/store/n085g8g1zr0g89nx5xw7byhv5crb7c11-dbus-1.14.8
  /nix/store/li0g8qzyk5gg6cn13lfx554j24ldlgb3-dbus-1.14.8-dev
  /nix/store/wsv1wwrazlb6bjszbfb91xq8h5z17ggk-dbus-1.14.8-lib
  /nix/store/vq039xns51anqyns9b6zpbxq03k556vv-dconf-0.40.0-lib
  /nix/store/4ws2i5rqhj9ynj8b4gq20f5wm0ia4ncz-dejavu-fonts-minimal-2.37
  /nix/store/723nhfsks9yhm1dig5pbldjivglnnj1m-desktop-file-utils-0.26
  /nix/store/rln6hxz98q6mrr194ix1xczbsj3nfdcq-die-hook
  /nix/store/s9y39dvwgr3qs65bczrs48siz048lqaf-dns-root-data-2019-01-11
  /nix/store/fpbp6k3qawrh1lcyj0jcsgmfp8lw6v5d-electron-asar-3.2.4
  /nix/store/8hy9xdnczdpn846qpsybwlpk5l607lbj-elfutils-0.189
  /nix/store/6gisb5y3fndzzhvp80c0qclmx6af5ycb-expand-response-params
  /nix/store/37ramfl74sikznihqcr1ahkfb1k20rzd-expat-2.5.0-dev
  /nix/store/r5ri95x49gj619pjw73fzd1bk855rxyz-fontconfig-2.14.2
  /nix/store/svw2wwl8cyhfahhvrmrg82njrsv8g8m2-fontconfig-2.14.2-bin
  /nix/store/0ck6684pplzd5hqdig9xigzh79fx7pp4-fontconfig-2.14.2-dev
  /nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib
  /nix/store/m4x37ybsl08x0iy7zd89z99286r79gij-freetype-2.13.1
  /nix/store/i9qijis61wqpdcl8qapxn7fvim48wrqx-freetype-2.13.1-dev
  /nix/store/vkwk38h0c1xz7ryd10r52691v6spfwsk-fribidi-1.0.13
  /nix/store/86b8xgf8hmmwn7da0m7fpql7dn0rihf1-fribidi-1.0.13-dev
  /nix/store/3kcrg03ascmnw1vq7qn06q8wvkwpvc9v-gdk-pixbuf-2.42.10
  /nix/store/l0c92vrr2q0ndggvk3bwm6pwyh07g2zq-gdk-pixbuf-2.42.10-dev
  /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4
  /nix/store/16d7k6ljgy635fz5jn1flnvpx1gnx9cp-glib-2.76.4-bin
  /nix/store/r42xpf7xnf38b7gky66ixrzzbfr12bgj-glib-2.76.4-dev
  /nix/store/ra3a723sbfdy3dk6hsi38liin9lhvs0m-glibc-iconv-2.37
  /nix/store/8zkv8ylir9ydi2y45j21s7nq1gmxvdd5-gmp-with-cxx-6.3.0
  /nix/store/xqvjw947dlsi2w38i0804hsgjmbgk7mp-gmp-with-cxx-6.3.0-dev
  /nix/store/qz7r53iw0f0n254ia5phm9p80sf8jwzp-gnupg-2.4.1
  /nix/store/vsd3d778l50a0mzba9rggp8y80ddhs2x-gnutls-3.8.1
  /nix/store/ds2asd1yanc7lk55lax1p2l0f8082fc8-gobject-introspection-1.76.1
  /nix/store/cs39vvsivfr7mjdrgf8k72946gkfyfcb-graphite2-1.3.14
  /nix/store/b0xd0h3ia45mdr9648jx0sni9sh5s73s-graphite2-1.3.14-dev
  /nix/store/fv21svcl9cla13j11cjbsz8lqy05wjcb-gsettings-desktop-schemas-44.0
  /nix/store/vdxbd9di4rzkg8q2inqdmww8lgc9h3ad-gtk+3-3.24.38
  /nix/store/pi20rm2hq7p2w3s56896sdb0yflpjzfx-gtk+3-3.24.38-dev
  /nix/store/1w4i6lkwgg929i8wh8x5gn5x6g02vpvq-harfbuzz-7.3.0
  /nix/store/fh8y1x1bj8prw6ac05a5i3gssyrrkxpr-harfbuzz-7.3.0-dev
  /nix/store/cs85lw0ay16nnabk42w61ms3p6a5mv4q-hwdata-0.373
  /nix/store/a0wi3gpccqkr05g454xazcc7c40s8k5c-icu4c-73.2
  /nix/store/310xmk9wflkx4yyh8lyvj04vz4x13r2k-icu4c-73.2-dev
  /nix/store/v1vn55jy7wg8is3jxd7jai2rzish2mhz-iptables-1.8.9
  /nix/store/fh61aqm2a6s0z3pf13rza725133nbc2v-iso-codes-4.15.0
  /nix/store/l411ilis5hm1m814i8fqvd7hb86gpwsm-json-c-0.16
  /nix/store/ym69r2rljx2z5fgs7sv0qykapjny0h7k-json-glib-1.6.6
  /nix/store/x4jnkjc5229rawl7kpdhnmyy25y67ssb-libGL-1.6.0
  /nix/store/28mnqmy9dc5lyry186hx9y4rv84z7nxy-libGL-1.6.0-dev
  /nix/store/x189cdvb0kham2iix774gh133f1mhv2p-libICE-1.1.1
  /nix/store/d6d737r6c22vggd8whh6cls0gy79clni-libICE-1.1.1-dev
  /nix/store/blgc2716r83f3shjzaqrhb0q5nc4ia7l-libSM-1.2.4
  /nix/store/j63y1h23gzdaaksb5rf3w8sjnmm7p881-libSM-1.2.4-dev
  /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6
  /nix/store/qjn24hjipy8515qn431zmakhkjlhws3j-libX11-1.8.6-dev
  /nix/store/wl4nsypa8rz0vnh813bj5zm97qwsp58n-libXScrnSaver-1.2.4
  /nix/store/xlm5yy9iq15imz041rcfmfhjvrf5w1xy-libXau-1.0.11
  /nix/store/awykrmi3fmhm3k1si6akpn1rzqa14pnk-libXau-1.0.11-dev
  /nix/store/pcyhskflsx8h2h3161sfkw00bjd7wj8l-libXcomposite-0.4.6
  /nix/store/5mz9xfpq79zv66bckzzg2kbq0lh6jk37-libXcomposite-0.4.6-dev
  /nix/store/ki11nw5sq525iyizsfas4sii8ggabqrw-libXcursor-1.2.1
  /nix/store/5sg0ymqvf7hjknb76rxhzk3zjpym573z-libXcursor-1.2.1-dev
  /nix/store/27zclmm5dk0n7d3dl6252p4nzdnq8g47-libXdamage-1.1.6
  /nix/store/56ynm98wlvqawissk0z2z15vi3ad4g2c-libXdamage-1.1.6-dev
  /nix/store/aj4c653wzgvfl51r7jd6f11wad4982w0-libXdmcp-1.1.4
  /nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5
  /nix/store/31v853584kpbas2l9z7h6fjsyb86r4qh-libXext-1.3.5-dev
  /nix/store/yf515ggg1sxf1f9ld7yx84l5pbh9cb9f-libXfixes-6.0.1
  /nix/store/ja707h9nig3s3k1fp0zjf1kc4rwhhlb2-libXfixes-6.0.1-dev
  /nix/store/8cbdz45pdlqfac4srp9jyl3csl25g5cg-libXft-2.3.8
  /nix/store/8fz4c736732jvmzj8qgibap51q9g8rda-libXft-2.3.8-dev
  /nix/store/2bg3x4i0qbpq9s6pif202jlfqmcjskhr-libXi-1.8.1
  /nix/store/xzl4m864j1gx8w735r8bgnyh53ghl621-libXi-1.8.1-dev
  /nix/store/rccxcsz0kd5c6k0sq1zr3bfdq0f75rm5-libXinerama-1.1.5
  /nix/store/7hq6hxkc9nlgz560gj4ga8by7qw6hj8w-libXinerama-1.1.5-dev
  /nix/store/mb8dmfh437h2khnrdmv31rvi8r0gw5w0-libXrandr-1.5.3
  /nix/store/v93n4sqabws87nabg2c20nahq6jf4aqa-libXrandr-1.5.3-dev
  /nix/store/rnz775l115hnrvqpxp231jfy68vfrpc6-libXrender-0.9.11
  /nix/store/gl76pschcv7gp1bh4zxzncl9337w0jy8-libXrender-0.9.11-dev
  /nix/store/jmdzm8ma8mycj46vz5y4gsz82ky6574x-libXtst-1.2.4
  /nix/store/y8r1kk6mkr26sa5hxcabrqp9fyhspyyp-libXxf86vm-1.1.5
  /nix/store/lxhh9bp8zm6928vhlf82xv770x4vscsh-libXxf86vm-1.1.5-dev
  /nix/store/xh6pkcbv6b0y1r27qz8jfd2sr23zglj9-libapparmor-3.1.6
  /nix/store/7aiaiwc3ikxgdmva1bdjsxi7k41gvd58-libargon2-20190702
  /nix/store/0hnmrx41fva6vapq7hc52d1vg5znvi7k-libassuan-2.5.6
  /nix/store/ra6bj68i205dfsxw15a8pahipmns6lfy-libbpf-1.2.2
  /nix/store/v7kbwinjn052c52aw7pzgnab8wzbhlsf-libcap-2.69
  /nix/store/9kk0f0zw0miimbrw7h9z4mga4frkyqk2-libcap-2.69-dev
  /nix/store/zc0cdkizhsjdas1hmgbf88by1drz1y9k-libcap-ng-0.8.3
  /nix/store/5fzmzhxf9f7897mryk24fdsxd1kairhp-libcbor-unstable-2023-01-29
  /nix/store/im697v47zqj607vi0qppv4nwljicb7l9-libdaemon-0.14
  /nix/store/bqiac63nqsjz0z8qhy1ds8izvxl5vnq4-libdatrie-2019-12-20-lib
  /nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0
  /nix/store/a62i3x8s3h4kn9k7kw1c3by30zwbgzgi-libdeflate-1.18
  /nix/store/vkx5pzppws118lij4saw70sma2zm110q-libdrm-2.4.115
  /nix/store/zg2f63iw9ng90h016w227jk19i1akxxk-libdrm-2.4.115-bin
  /nix/store/sy4nc4zg7rw166fw0ars21ml79m6j5ad-libdrm-2.4.115-dev
  /nix/store/5ixir6sa7549nlzxjrwdh2ngxg2w4lwv-libelf-0.8.13
  /nix/store/lvqsssprankg5p7d94q7ik4b497hs5kd-libepoxy-1.5.10
  /nix/store/6xvkbj7nx5mzl0j1p1f5sbdi580zmq70-libevent-2.1.12
  /nix/store/iyv7fc6l0dnp1hd0pqwdypsa5ymnvy1x-libffi-3.4.4-dev
  /nix/store/zbwkzv2w158v8glccg57l2cnqsfsb4pv-libfido2-1.13.0
  /nix/store/1m1zq67vzwcl7xrpy71hz1xj8y38xxpr-libgcrypt-1.10.2
  /nix/store/wg0c90d9clr6fpamjnlpbsmdzhn75l83-libglvnd-1.6.0
  /nix/store/wvgr0hx42b3a4npxnmb8pi1ln9bsr1bz-libglvnd-1.6.0-dev
  /nix/store/dzlydz2a1j51qcyyqcarwcl0rqi5ci29-libgpg-error-1.47
  /nix/store/qrvli4iq32xmvlq7iyga0ln7sar2gdvy-libgpg-error-1.47-dev
  /nix/store/br495zx8bp47sggqfqxmvr3riqwxsyij-libjpeg-turbo-2.1.5.1
  /nix/store/53vpx6qxhq3h9r5nix41l9x0zwxxsdgz-libjpeg-turbo-2.1.5.1-bin
  /nix/store/nvw39sigs6jh0yx3i354hkiwiqdz6j5s-libjpeg-turbo-2.1.5.1-dev
  /nix/store/hrcywgx08846ccrgqldygm2ay389b0ni-libkrb5-1.20.1
  /nix/store/a7raqc69ifvy2a5pxlvry789ch9ll41v-libkrb5-1.20.1-dev
  /nix/store/7mzb9sd67qbgpx7cr36gw74dfmd6rxas-libmicrohttpd-0.9.71
  /nix/store/qk51kvsk35v77c2gmb1dr9ii5k6nlp3x-libmnl-1.0.5
  /nix/store/bsw2jcgka8rscnns3bp4w2a0hwr0nlbg-libnetfilter_conntrack-1.0.9
  /nix/store/hin1xgzyq4mdwhjrnkfnrvk0j1x7p3mz-libnfnetlink-1.0.2
  /nix/store/midiasincv0r4kv0wwyqg0cg58p6s095-libnftnl-1.2.6
  /nix/store/fqnbs9nxkrq3jxjv7i3726rar84w9vxh-libnl-3.7.0
  /nix/store/5xx01m9hw51zd6pm1vp7rpdkp9fng4by-libnotify-0.8.2
  /nix/store/f48n9lrbaqbcxqz8imlvq3apa1sj0p60-libnotify-0.8.2-dev
  /nix/store/q5r3sr4z69rwfklh8hlaw35v99pyfq46-libpaper-1.1.28
  /nix/store/k4yns75wdg3xg9m80ny0z1xjck6gcr7a-libpcap-1.10.4
  /nix/store/azmi5wgqpspnv11449cbq1x9rvgkv0ll-libpciaccess-0.17
  /nix/store/dqhf4s5p6ds96kgqi1i4zr4pynz645p1-libpng-apng-1.6.39
  /nix/store/ir11qjrcmkb8d3c3rmd5xf3m1c0xflgm-libpng-apng-1.6.39-dev
  /nix/store/k35jmqj4fipli8f5w8h83lvdnk9rlrdr-libpsl-0.21.2
  /nix/store/jb7nacvnhac7p52mnjr171rk2kjh74yh-librsvg-2.56.3
  /nix/store/3a9yblyb4c00cgx6a2nzclcyjc9qkljh-librsvg-2.56.3-dev
  /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5
  /nix/store/37dfd0hjwi4n3ib76f247pih0baw0649-libsecret-0.20.5-dev
  /nix/store/gr3gbc3bdm6db173zy49jh7c6sbkk4yj-libselinux-3.3
  /nix/store/4wqgpzylcb2iyq0jh5lh13b8qx9x7jkf-libsoup-2.74.3
  /nix/store/yaf0hapy0c7av7p27ajlv0l9p8xqjfjj-libsoup-3.4.2
  /nix/store/0dprq7mhb174x4afpbixsryja557bn3f-libssh2-1.11.0
  /nix/store/cy57cnc3q05xhdnsvzv2f3fzydpkpxrr-libssh2-1.11.0-dev
  /nix/store/m8c4n9jkb10nn98vh73b4qk14dlbfjb0-libtasn1-4.19.0
  /nix/store/bvrpg0hip342ji8x5y073j5npi9bppw1-libthai-0.1.29
  /nix/store/qrqvxkxb9mv85wkzlnjphi36z99c57j1-libtiff-4.5.1
  /nix/store/w5anr082vj3md6n22y9lrw30ycqqd1kx-libtiff-4.5.1-bin
  /nix/store/2c2n0813kyb08br33zlpg5kpxdk8wzgw-libtiff-4.5.1-dev
  /nix/store/izk4nwhbqix6q14ia6xd5fxgivajyxg5-libusb-1.0.26
  /nix/store/x4skf01gdicx255v5h9hrps91srw013p-libuv-1.46.0
  /nix/store/i16d5b30p7m07l29dcybmzc0rk23lmdd-libuv-1.46.0-dev
  /nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15
  /nix/store/19smgh46055mbfshw1xsiv7n5xcx30g5-libxcb-1.15-dev
  /nix/store/gj8rdi3zrgvxxdrpvpffjql8kb3cm9lj-libxkbcommon-1.5.0
  /nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2
  /nix/store/pyv1x511spx66ls3q84vhl75q6d4h6m6-libxkbfile-1.1.2-dev
  /nix/store/79qic7sy4c0hk42q73r5f5dqhx70v5xh-libxshmfence-1.3.2
  /nix/store/p2kg89fcwjgyqaa2xxr22i5pci0nz6b0-libxshmfence-1.3.2-dev
  /nix/store/j0597gj5ll5s3wynvx9jnq30r6lqaqks-linux-pam-1.5.2
  /nix/store/r8gb78ny61ny20xxxv9wb9vkba2y9qfm-lvm2-2.03.22-lib
  /nix/store/qcngy0qis2z619b65qs9vj5yrbnjlfqf-make-shell-wrapper-hook
  /nix/store/gqvjgd5bw1b8835kr18hccqnsax4mack-mesa-23.1.7
  /nix/store/wpbfrgfkm29f6cd2djjn3sw7xaw497wv-mesa-23.1.7-dev
  /nix/store/77alkhqvqskky7mzhgp8iwys3w0zhr03-mirrors-list
  /nix/store/95k04bddq08fr42rhij885w3h5hann0h-nettle-3.9.1
  /nix/store/c9j2dav2s46jcyvvjdfhg4a6vj1xbwsp-nghttp2-1.54.0
  /nix/store/hh3m67qg6ag6mrv8n5vg1asc9ksg167s-nghttp2-1.54.0-dev
  /nix/store/6fxlldjd1a0k4c772v6xaqnf0h7h0izi-nghttp2-1.54.0-lib
  /nix/store/fg86njc0q2djbyfaqvnaq7x0khpc6sf4-nodejs-18.17.1
  /nix/store/saamkm1w5wmkk6d5knyr5p119g4vx5qp-npth-1.6
  /nix/store/5pgrlgvvjvxm9ps5mc0zjirpdiqbmrw9-nspr-4.35
  /nix/store/58l0v4k5jp78b023qpry4c43s4cpgl0w-nspr-4.35-dev
  /nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90
  /nix/store/3jvrpizv5fpsrfwjx4a42ag2533igrc6-nss-3.90-dev
  /nix/store/i5xr255qgfr4pm06wvr4qmj5v9sw3hl2-openssl-3.0.10
  /nix/store/gdngkz6g9iinshbbszxdsi880d4q53i9-openssl-3.0.10-bin
  /nix/store/31r6lr2lf7lmzqm7qlkm3idxjyxfkypa-openssl-3.0.10-dev
  /nix/store/6dmyri5bxjsafkw066nq0i7lymrc6acn-p11-kit-0.25.0
  /nix/store/5cjwaqn77lkcgy0k6qmqafalis1gnda8-pango-1.50.14
  /nix/store/bj2q4q9iilfqqfaszy526q51l8r28sw3-pango-1.50.14-bin
  /nix/store/f7i9kbnk8cr9b44ac0mwfrgfmww0jlbf-pango-1.50.14-dev
  /nix/store/fc3f962bcy1v60yw280all8ri825mvlj-pcre-8.45
  /nix/store/26fssxyp9q2rvdg28mbygdgsyjw3hkjx-pcsclite-1.9.5
  /nix/store/xczvj45dhvy3rhxsn542j0famdi0qggp-pixman-0.42.2
  /nix/store/jrg80vr9zh27fag4jqs7rdizhklr7ihd-publicsuffix-list-unstable-2023-02-16
  /nix/store/y4qacw8z6386lpww3y1h4i8n2n8hpy0k-python3-3.10.12-env
  /nix/store/gj43jvdkdpimv2h5higf4n7phmsnwjq9-python3.10-pyelftools-0.29
  /nix/store/0v0fg66jf4ar5l3wwrylizz5qw16r4f2-ripgrep-13.0.0
  /nix/store/r8zgzqsx9165wp87a5f765i4rik6nyyy-shadow-4.13
  /nix/store/njjz33yy47ml8vnc87lcjr0j4n5pnz0x-shared-mime-info-2.2
  /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6
  /nix/store/fd7n4swcdz16kp0klpv5kxzqrvl4ph5x-systemd-253.6-dev
  /nix/store/1ndm1w96dz96x1sykkr8x46mgclhyq0b-tcb-1.2
  /nix/store/x97g2nhmq5ygmjlbz6x182qyp3c0678m-tpm2-tss-4.0.1
  /nix/store/ych53wvssd8z76cyj0aadb0cjh4rhd54-tracker-3.5.3
  /nix/store/nd3da9qyk3kakrnnjv1vmz3is684awg3-unbound-1.18.0-lib
  /nix/store/c6592j81jqyd1n1fwhz35k5a7nbag3x2-unzip-6.0
  /nix/store/achrdc266v18j3wrfjb4cq85hm60flp3-util-linux-minimal-2.39.2
  /nix/store/935mr5rd6hbikhl0csif7jspk6fhx4cc-util-linux-minimal-2.39.2-bin
  /nix/store/gsnmcfm9c5kgpz3m23r575pasi3dpq5q-util-linux-minimal-2.39.2-dev
  /nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0
  /nix/store/3jj0p2kz09sjdy79b9vcj0is8wygg44j-wayland-1.22.0-bin
  /nix/store/jw8naxzilngf37hjpi7lp87nryls412r-wayland-1.22.0-dev
  /nix/store/p5l5kh1mq97qvsd9xww7agf86x4g1dv1-wayland-protocols-1.32
  /nix/store/kp4a9pl1z4cjn8xcwkm6zr5l0cvrqkjy-wrap-gapps-hook
  /nix/store/cgaf6pw8l72fdi1i2ljgm3r2flmm3fya-xcb-util-0.4.1
  /nix/store/1xjb8w2swhabdkmlbgi5pc3ra2fa6ix9-xcb-util-0.4.1-dev
  /nix/store/bmz92dmvlfwcd4pbj8dl2yzk590dyhhq-xkeyboard-config-2.39
  /nix/store/i577141cp6125c2cqbixnwz7gi5gvp3g-xorgproto-2023.2
  /nix/store/aadhjv4gwgmdbivjgaaww1qxaqy2z644-xz-5.4.4-dev
copying path '/nix/store/4ws2i5rqhj9ynj8b4gq20f5wm0ia4ncz-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/fv21svcl9cla13j11cjbsz8lqy05wjcb-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/achrdc266v18j3wrfjb4cq85hm60flp3-util-linux-minimal-2.39.2' from 'https://cache.nixos.org'...
copying path '/nix/store/i577141cp6125c2cqbixnwz7gi5gvp3g-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/yp579zn897vg3psdsyprnhm6w2rvshv0-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/p5l5kh1mq97qvsd9xww7agf86x4g1dv1-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/64xks98xb2jm53gvv0ykbzf19ch1gpz5-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/fh61aqm2a6s0z3pf13rza725133nbc2v-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s9y39dvwgr3qs65bczrs48siz048lqaf-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/36hyvh6rd13ihlyzyfsjifdsiq39h89z-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rln6hxz98q6mrr194ix1xczbsj3nfdcq-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/37ramfl74sikznihqcr1ahkfb1k20rzd-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v6kfc476jvdakfmcx6wfjkm0zhfb45l1-curl-8.2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/j9kfab63mcjd5qsk4b6cpapni4nllvs3-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/0v0fg66jf4ar5l3wwrylizz5qw16r4f2-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gklfy3bdws36icmbm5paybnn47dqc7n5-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c6592j81jqyd1n1fwhz35k5a7nbag3x2-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rlfcrfv8xqx5fabq83blca8vrx7yn7qx-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/8hy9xdnczdpn846qpsybwlpk5l607lbj-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/6gisb5y3fndzzhvp80c0qclmx6af5ycb-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/r5ri95x49gj619pjw73fzd1bk855rxyz-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/f4isky6zdbbb899chac6vhxhza9xzqaq-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/vkwk38h0c1xz7ryd10r52691v6spfwsk-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/xzzfs1s7zdvi7iwq1mhbpz2gyivpmnd2-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cs39vvsivfr7mjdrgf8k72946gkfyfcb-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/8zkv8ylir9ydi2y45j21s7nq1gmxvdd5-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ra3a723sbfdy3dk6hsi38liin9lhvs0m-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/kjw72ar93v76b2f5lbffdszg34c3cjrz-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/cs85lw0ay16nnabk42w61ms3p6a5mv4q-hwdata-0.373' from 'https://cache.nixos.org'...
copying path '/nix/store/l411ilis5hm1m814i8fqvd7hb86gpwsm-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/a0wi3gpccqkr05g454xazcc7c40s8k5c-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/x189cdvb0kham2iix774gh133f1mhv2p-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xlm5yy9iq15imz041rcfmfhjvrf5w1xy-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/aj4c653wzgvfl51r7jd6f11wad4982w0-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7aiaiwc3ikxgdmva1bdjsxi7k41gvd58-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/xh6pkcbv6b0y1r27qz8jfd2sr23zglj9-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/v7kbwinjn052c52aw7pzgnab8wzbhlsf-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/86b8xgf8hmmwn7da0m7fpql7dn0rihf1-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b0xd0h3ia45mdr9648jx0sni9sh5s73s-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ra6bj68i205dfsxw15a8pahipmns6lfy-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xqvjw947dlsi2w38i0804hsgjmbgk7mp-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9lhfjj5x77m9s1j15jr9fcn9lpfwi9fl-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zc0cdkizhsjdas1hmgbf88by1drz1y9k-libcap-ng-0.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/5fzmzhxf9f7897mryk24fdsxd1kairhp-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/im697v47zqj607vi0qppv4nwljicb7l9-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/d6d737r6c22vggd8whh6cls0gy79clni-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/blgc2716r83f3shjzaqrhb0q5nc4ia7l-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/bqiac63nqsjz0z8qhy1ds8izvxl5vnq4-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/a62i3x8s3h4kn9k7kw1c3by30zwbgzgi-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/awykrmi3fmhm3k1si6akpn1rzqa14pnk-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5ixir6sa7549nlzxjrwdh2ngxg2w4lwv-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/6xvkbj7nx5mzl0j1p1f5sbdi580zmq70-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/9kk0f0zw0miimbrw7h9z4mga4frkyqk2-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dzlydz2a1j51qcyyqcarwcl0rqi5ci29-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/iyv7fc6l0dnp1hd0pqwdypsa5ymnvy1x-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fqnbs9nxkrq3jxjv7i3726rar84w9vxh-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hrcywgx08846ccrgqldygm2ay389b0ni-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/br495zx8bp47sggqfqxmvr3riqwxsyij-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qk51kvsk35v77c2gmb1dr9ii5k6nlp3x-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/q5r3sr4z69rwfklh8hlaw35v99pyfq46-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/azmi5wgqpspnv11449cbq1x9rvgkv0ll-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/hin1xgzyq4mdwhjrnkfnrvk0j1x7p3mz-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/j63y1h23gzdaaksb5rf3w8sjnmm7p881-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dqhf4s5p6ds96kgqi1i4zr4pynz645p1-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/bvrpg0hip342ji8x5y073j5npi9bppw1-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/m8c4n9jkb10nn98vh73b4qk14dlbfjb0-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/izk4nwhbqix6q14ia6xd5fxgivajyxg5-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/79qic7sy4c0hk42q73r5f5dqhx70v5xh-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bsw2jcgka8rscnns3bp4w2a0hwr0nlbg-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/m4x37ybsl08x0iy7zd89z99286r79gij-freetype-2.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j0597gj5ll5s3wynvx9jnq30r6lqaqks-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/midiasincv0r4kv0wwyqg0cg58p6s095-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vkx5pzppws118lij4saw70sma2zm110q-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/x4skf01gdicx255v5h9hrps91srw013p-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ir11qjrcmkb8d3c3rmd5xf3m1c0xflgm-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0hnmrx41fva6vapq7hc52d1vg5znvi7k-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qcngy0qis2z619b65qs9vj5yrbnjlfqf-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qrvli4iq32xmvlq7iyga0ln7sar2gdvy-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1m1zq67vzwcl7xrpy71hz1xj8y38xxpr-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r8gb78ny61ny20xxxv9wb9vkba2y9qfm-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/i16d5b30p7m07l29dcybmzc0rk23lmdd-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/77alkhqvqskky7mzhgp8iwys3w0zhr03-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/95k04bddq08fr42rhij885w3h5hann0h-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/53vpx6qxhq3h9r5nix41l9x0zwxxsdgz-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qrqvxkxb9mv85wkzlnjphi36z99c57j1-libtiff-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/p2kg89fcwjgyqaa2xxr22i5pci0nz6b0-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c9j2dav2s46jcyvvjdfhg4a6vj1xbwsp-nghttp2-1.54.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6fxlldjd1a0k4c772v6xaqnf0h7h0izi-nghttp2-1.54.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5pgrlgvvjvxm9ps5mc0zjirpdiqbmrw9-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/saamkm1w5wmkk6d5knyr5p119g4vx5qp-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/i5xr255qgfr4pm06wvr4qmj5v9sw3hl2-openssl-3.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/26fssxyp9q2rvdg28mbygdgsyjw3hkjx-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/6dmyri5bxjsafkw066nq0i7lymrc6acn-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fc3f962bcy1v60yw280all8ri825mvlj-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/39mp2wklnc3cmrknfr0smbdldfrv71wc-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zg2f63iw9ng90h016w227jk19i1akxxk-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zbwkzv2w158v8glccg57l2cnqsfsb4pv-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nvw39sigs6jh0yx3i354hkiwiqdz6j5s-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k4yns75wdg3xg9m80ny0z1xjck6gcr7a-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/19smgh46055mbfshw1xsiv7n5xcx30g5-libxcb-1.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w5anr082vj3md6n22y9lrw30ycqqd1kx-libtiff-4.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/gqvjgd5bw1b8835kr18hccqnsax4mack-mesa-23.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/sy4nc4zg7rw166fw0ars21ml79m6j5ad-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hh3m67qg6ag6mrv8n5vg1asc9ksg167s-nghttp2-1.54.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qz7r53iw0f0n254ia5phm9p80sf8jwzp-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/58l0v4k5jp78b023qpry4c43s4cpgl0w-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gr3gbc3bdm6db173zy49jh7c6sbkk4yj-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/a7raqc69ifvy2a5pxlvry789ch9ll41v-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xczvj45dhvy3rhxsn542j0famdi0qggp-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/i9qijis61wqpdcl8qapxn7fvim48wrqx-freetype-2.13.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jrg80vr9zh27fag4jqs7rdizhklr7ihd-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/gj43jvdkdpimv2h5higf4n7phmsnwjq9-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/k35jmqj4fipli8f5w8h83lvdnk9rlrdr-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1ndm1w96dz96x1sykkr8x46mgclhyq0b-tcb-1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/v1vn55jy7wg8is3jxd7jai2rzish2mhz-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/3jj0p2kz09sjdy79b9vcj0is8wygg44j-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/svw2wwl8cyhfahhvrmrg82njrsv8g8m2-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/x97g2nhmq5ygmjlbz6x182qyp3c0678m-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nd3da9qyk3kakrnnjv1vmz3is684awg3-unbound-1.18.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4' from 'https://cache.nixos.org'...
copying path '/nix/store/cgaf6pw8l72fdi1i2ljgm3r2flmm3fya-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r8zgzqsx9165wp87a5f765i4rik6nyyy-shadow-4.13' from 'https://cache.nixos.org'...
copying path '/nix/store/aadhjv4gwgmdbivjgaaww1qxaqy2z644-xz-5.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bmz92dmvlfwcd4pbj8dl2yzk590dyhhq-xkeyboard-config-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/0ck6684pplzd5hqdig9xigzh79fx7pp4-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/vsd3d778l50a0mzba9rggp8y80ddhs2x-gnutls-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pcyhskflsx8h2h3161sfkw00bjd7wj8l-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qjn24hjipy8515qn431zmakhkjlhws3j-libX11-1.8.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wsv1wwrazlb6bjszbfb91xq8h5z17ggk-dbus-1.14.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/310xmk9wflkx4yyh8lyvj04vz4x13r2k-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yf515ggg1sxf1f9ld7yx84l5pbh9cb9f-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rnz775l115hnrvqpxp231jfy68vfrpc6-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/2c2n0813kyb08br33zlpg5kpxdk8wzgw-libtiff-4.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/y4qacw8z6386lpww3y1h4i8n2n8hpy0k-python3-3.10.12-env' from 'https://cache.nixos.org'...
copying path '/nix/store/0dprq7mhb174x4afpbixsryja557bn3f-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ki11nw5sq525iyizsfas4sii8ggabqrw-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gdngkz6g9iinshbbszxdsi880d4q53i9-openssl-3.0.10-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/27zclmm5dk0n7d3dl6252p4nzdnq8g47-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/jw8naxzilngf37hjpi7lp87nryls412r-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/31v853584kpbas2l9z7h6fjsyb86r4qh-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wl4nsypa8rz0vnh813bj5zm97qwsp58n-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ja707h9nig3s3k1fp0zjf1kc4rwhhlb2-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5sg0ymqvf7hjknb76rxhzk3zjpym573z-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c2hsi5zwgvm0zcs9izp85xqac360cli0-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wgg0rx5n1pn9191dq88hga54sk0b3y56-curl-8.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rccxcsz0kd5c6k0sq1zr3bfdq0f75rm5-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5mz9xfpq79zv66bckzzg2kbq0lh6jk37-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2bg3x4i0qbpq9s6pif202jlfqmcjskhr-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n085g8g1zr0g89nx5xw7byhv5crb7c11-dbus-1.14.8' from 'https://cache.nixos.org'...
copying path '/nix/store/8cbdz45pdlqfac4srp9jyl3csl25g5cg-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/56ynm98wlvqawissk0z2z15vi3ad4g2c-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gl76pschcv7gp1bh4zxzncl9337w0jy8-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mb8dmfh437h2khnrdmv31rvi8r0gw5w0-libXrandr-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/y8r1kk6mkr26sa5hxcabrqp9fyhspyyp-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/jmdzm8ma8mycj46vz5y4gsz82ky6574x-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xzl4m864j1gx8w735r8bgnyh53ghl621-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7hq6hxkc9nlgz560gj4ga8by7qw6hj8w-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lxhh9bp8zm6928vhlf82xv770x4vscsh-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v93n4sqabws87nabg2c20nahq6jf4aqa-libXrandr-1.5.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wg0c90d9clr6fpamjnlpbsmdzhn75l83-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pyv1x511spx66ls3q84vhl75q6d4h6m6-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1xjb8w2swhabdkmlbgi5pc3ra2fa6ix9-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wpbfrgfkm29f6cd2djjn3sw7xaw497wv-mesa-23.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8fz4c736732jvmzj8qgibap51q9g8rda-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/li0g8qzyk5gg6cn13lfx554j24ldlgb3-dbus-1.14.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/31r6lr2lf7lmzqm7qlkm3idxjyxfkypa-openssl-3.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g94vm9hncx638hmigkcldbqndxvy3zll-curl-8.2.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7mzb9sd67qbgpx7cr36gw74dfmd6rxas-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6' from 'https://cache.nixos.org'...
copying path '/nix/store/wvgr0hx42b3a4npxnmb8pi1ln9bsr1bz-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x4jnkjc5229rawl7kpdhnmyy25y67ssb-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/935mr5rd6hbikhl0csif7jspk6fhx4cc-util-linux-minimal-2.39.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3jvrpizv5fpsrfwjx4a42ag2533igrc6-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lvqsssprankg5p7d94q7ik4b497hs5kd-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/cy57cnc3q05xhdnsvzv2f3fzydpkpxrr-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/28mnqmy9dc5lyry186hx9y4rv84z7nxy-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gj8rdi3zrgvxxdrpvpffjql8kb3cm9lj-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fg86njc0q2djbyfaqvnaq7x0khpc6sf4-nodejs-18.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rh4z0gl3dgdapx3vl9d8ngncjzg2yrc9-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ym69r2rljx2z5fgs7sv0qykapjny0h7k-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1w4i6lkwgg929i8wh8x5gn5x6g02vpvq-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/16d7k6ljgy635fz5jn1flnvpx1gnx9cp-glib-2.76.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3kcrg03ascmnw1vq7qn06q8wvkwpvc9v-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/723nhfsks9yhm1dig5pbldjivglnnj1m-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/vq039xns51anqyns9b6zpbxq03k556vv-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hjic5yz9kb4h6dw2avw504z5j3fxgmjx-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/68gryaj4zkh9875mlnqzc2z57liv40v2-curl-8.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/4wqgpzylcb2iyq0jh5lh13b8qx9x7jkf-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/yaf0hapy0c7av7p27ajlv0l9p8xqjfjj-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r42xpf7xnf38b7gky66ixrzzbfr12bgj-glib-2.76.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/njjz33yy47ml8vnc87lcjr0j4n5pnz0x-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
building '/nix/store/jfv1kavm2rajlyf7zz0izqf5jqdx250j-code-url-handler.desktop.drv'...
building '/nix/store/mssiwx1s4h54qxb6fnyqss076xjapgxn-code.desktop.drv'...
copying path '/nix/store/5xx01m9hw51zd6pm1vp7rpdkp9fng4by-libnotify-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1xiddaix84wwfjcxfdsdcm8whacw3sgs-cups-2.4.6-lib' from 'https://cache.nixos.org'...
/nix/store/b017imkbjc3clyrcyi9npja4kf4rc2wl-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/7jldl45jw80gmjgn7fvanpx9mmz19l8a-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/ds2asd1yanc7lk55lax1p2l0f8082fc8-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gsnmcfm9c5kgpz3m23r575pasi3dpq5q-util-linux-minimal-2.39.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5cjwaqn77lkcgy0k6qmqafalis1gnda8-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/fh8y1x1bj8prw6ac05a5i3gssyrrkxpr-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fd7n4swcdz16kp0klpv5kxzqrvl4ph5x-systemd-253.6-dev' from 'https://cache.nixos.org'...
building '/nix/store/98xx6yh6z0x5mz6c77b1n8q9kn92zkns-VSCode_1.82.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/l0c92vrr2q0ndggvk3bwm6pwyh07g2zq-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ppaay3zm48dh5hwf3z3g6g8kwg6jfb1g-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/37dfd0hjwi4n3ib76f247pih0baw0649-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.82.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134  100   134    0     0   1388      0 --:--:-- --:--:-- --:--:--  1395
copying path '/nix/store/bj2q4q9iilfqqfaszy526q51l8r28sw3-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jb7nacvnhac7p52mnjr171rk2kjh74yh-librsvg-2.56.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ych53wvssd8z76cyj0aadb0cjh4rhd54-tracker-3.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9bn1s410yysh0l9wgfdi5p3p7w49sp50-cups-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/aq1y5a7x6k1zmr4kn27fdkv86qnrvkxw-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f48n9lrbaqbcxqz8imlvq3apa1sj0p60-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f7i9kbnk8cr9b44ac0mwfrgfmww0jlbf-pango-1.50.14-dev' from 'https://cache.nixos.org'...
100  129M  100  129M    0     0   150M      0 --:--:-- --:--:-- --:--:--     0
copying path '/nix/store/3a9yblyb4c00cgx6a2nzclcyjc9qkljh-librsvg-2.56.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fpbp6k3qawrh1lcyj0jcsgmfp8lw6v5d-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vdxbd9di4rzkg8q2inqdmww8lgc9h3ad-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/lwm2vf4i6zqpm7vzkc27i2bk04mpq6sa-cups-2.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pi20rm2hq7p2w3s56896sdb0yflpjzfx-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kp4a9pl1z4cjn8xcwkm6zr5l0cvrqkjy-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/hnfs7ligxqgfp5637n7a824jz8vcfy2m-vscode-1.82.2.drv'...
unpacking sources
unpacking source archive /nix/store/8nc1h13zn1di8awsfw79fnm211da1w7b-VSCode_1.82.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1694670691 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
updateAutotoolsGnuConfigScriptsPhase
glibPreInstallPhase
glibPreInstallPhase
glibPreInstallPhase
installing
glibPreFixupPhase
glibPreFixupPhase
glibPreFixupPhase
gappsWrapperArgsHook
dropIconThemeCache
dropIconThemeCache
dropIconThemeCache
post-installation fixup
Wrapping program '/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libffmpeg.so
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libGLESv2.so
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/chrome-sandbox
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/code
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libEGL.so
checking for references to /build/ in /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2...
patching script interpreter paths in /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/sh"
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/c6592j81jqyd1n1fwhz35k5a7nbag3x2-unzip-6.0/lib'),
          PosixPath('/nix/store/c2hsi5zwgvm0zcs9izp85xqac360cli0-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/kjw72ar93v76b2f5lbffdszg34c3cjrz-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/fpbp6k3qawrh1lcyj0jcsgmfp8lw6v5d-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/kp4a9pl1z4cjn8xcwkm6zr5l0cvrqkjy-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/qcngy0qis2z619b65qs9vj5yrbnjlfqf-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/rln6hxz98q6mrr194ix1xczbsj3nfdcq-die-hook/lib'),
          PosixPath('/nix/store/pi20rm2hq7p2w3s56896sdb0yflpjzfx-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/aq1y5a7x6k1zmr4kn27fdkv86qnrvkxw-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/li0g8qzyk5gg6cn13lfx554j24ldlgb3-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/37ramfl74sikznihqcr1ahkfb1k20rzd-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/c0fdha4334wganpnf4k4kkskfix91k7x-expat-2.5.0/lib'),
          PosixPath('/nix/store/wsv1wwrazlb6bjszbfb91xq8h5z17ggk-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/n085g8g1zr0g89nx5xw7byhv5crb7c11-dbus-1.14.8/lib'),
          PosixPath('/nix/store/r42xpf7xnf38b7gky66ixrzzbfr12bgj-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/pcs65d7kzpd5dq3wm1nx99i3ax8y1dw6-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib'),
          PosixPath('/nix/store/iyv7fc6l0dnp1hd0pqwdypsa5ymnvy1x-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/xaz82jmpn8xj9y0v5jxxlrqrwpll832p-libffi-3.4.4/lib'),
          PosixPath('/nix/store/2556v76mb7wdjhfmw3s8shx4mnkp62h4-gettext-0.21.1/lib'),
          PosixPath('/nix/store/ra3a723sbfdy3dk6hsi38liin9lhvs0m-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/16d7k6ljgy635fz5jn1flnvpx1gnx9cp-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib'),
          PosixPath('/nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/ppaay3zm48dh5hwf3z3g6g8kwg6jfb1g-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/0ck6684pplzd5hqdig9xigzh79fx7pp4-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/i9qijis61wqpdcl8qapxn7fvim48wrqx-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/gklfy3bdws36icmbm5paybnn47dqc7n5-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/dwxydys9kcz5l2901asxdvh3qdh981b1-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/rmgpmxddh2hl3yl43f1kacrpd85cdrs4-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/hismndsm0gsgb4aqji6jqvd93m8djjsq-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/c0cvk07d05qa13jazzs7aiqb68szvdb8-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/ly50zpp657jp6wvs29abffnxx33ifafh-brotli-1.0.9/lib'),
          PosixPath('/nix/store/ir11qjrcmkb8d3c3rmd5xf3m1c0xflgm-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/dqhf4s5p6ds96kgqi1i4zr4pynz645p1-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/m4x37ybsl08x0iy7zd89z99286r79gij-freetype-2.13.1/lib'),
          PosixPath('/nix/store/svw2wwl8cyhfahhvrmrg82njrsv8g8m2-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/xczvj45dhvy3rhxsn542j0famdi0qggp-pixman-0.42.2/lib'),
          PosixPath('/nix/store/31v853584kpbas2l9z7h6fjsyb86r4qh-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/i577141cp6125c2cqbixnwz7gi5gvp3g-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/awykrmi3fmhm3k1si6akpn1rzqa14pnk-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/xlm5yy9iq15imz041rcfmfhjvrf5w1xy-libXau-1.0.11/lib'),
          PosixPath('/nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5/lib'),
          PosixPath('/nix/store/gl76pschcv7gp1bh4zxzncl9337w0jy8-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/qjn24hjipy8515qn431zmakhkjlhws3j-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/19smgh46055mbfshw1xsiv7n5xcx30g5-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15/lib'),
          PosixPath('/nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib'),
          PosixPath('/nix/store/rnz775l115hnrvqpxp231jfy68vfrpc6-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/1xjb8w2swhabdkmlbgi5pc3ra2fa6ix9-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/cgaf6pw8l72fdi1i2ljgm3r2flmm3fya-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/28mnqmy9dc5lyry186hx9y4rv84z7nxy-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/x4jnkjc5229rawl7kpdhnmyy25y67ssb-libGL-1.6.0/lib'),
          PosixPath('/nix/store/wg0c90d9clr6fpamjnlpbsmdzhn75l83-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/wvgr0hx42b3a4npxnmb8pi1ln9bsr1bz-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/hjic5yz9kb4h6dw2avw504z5j3fxgmjx-cairo-1.16.0/lib'),
          PosixPath('/nix/store/86b8xgf8hmmwn7da0m7fpql7dn0rihf1-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/vkwk38h0c1xz7ryd10r52691v6spfwsk-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/l0c92vrr2q0ndggvk3bwm6pwyh07g2zq-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/2c2n0813kyb08br33zlpg5kpxdk8wzgw-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/a62i3x8s3h4kn9k7kw1c3by30zwbgzgi-libdeflate-1.18/lib'),
          PosixPath('/nix/store/nvw39sigs6jh0yx3i354hkiwiqdz6j5s-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/53vpx6qxhq3h9r5nix41l9x0zwxxsdgz-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/br495zx8bp47sggqfqxmvr3riqwxsyij-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/aadhjv4gwgmdbivjgaaww1qxaqy2z644-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/b1rpgx8n48m6520gakkf9rsqf7kv7sra-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/kfrcs055nxbkwd6yy39h5xxyrj8wrb73-xz-5.4.4/lib'),
          PosixPath('/nix/store/w5anr082vj3md6n22y9lrw30ycqqd1kx-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/qrqvxkxb9mv85wkzlnjphi36z99c57j1-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/3kcrg03ascmnw1vq7qn06q8wvkwpvc9v-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/fv21svcl9cla13j11cjbsz8lqy05wjcb-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/d6d737r6c22vggd8whh6cls0gy79clni-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/x189cdvb0kham2iix774gh133f1mhv2p-libICE-1.1.1/lib'),
          PosixPath('/nix/store/j63y1h23gzdaaksb5rf3w8sjnmm7p881-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/blgc2716r83f3shjzaqrhb0q5nc4ia7l-libSM-1.2.4/lib'),
          PosixPath('/nix/store/5mz9xfpq79zv66bckzzg2kbq0lh6jk37-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/ja707h9nig3s3k1fp0zjf1kc4rwhhlb2-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/yf515ggg1sxf1f9ld7yx84l5pbh9cb9f-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/pcyhskflsx8h2h3161sfkw00bjd7wj8l-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/5sg0ymqvf7hjknb76rxhzk3zjpym573z-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/ki11nw5sq525iyizsfas4sii8ggabqrw-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/56ynm98wlvqawissk0z2z15vi3ad4g2c-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/27zclmm5dk0n7d3dl6252p4nzdnq8g47-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/xzl4m864j1gx8w735r8bgnyh53ghl621-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/2bg3x4i0qbpq9s6pif202jlfqmcjskhr-libXi-1.8.1/lib'),
          PosixPath('/nix/store/v93n4sqabws87nabg2c20nahq6jf4aqa-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/mb8dmfh437h2khnrdmv31rvi8r0gw5w0-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/f7i9kbnk8cr9b44ac0mwfrgfmww0jlbf-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/fh8y1x1bj8prw6ac05a5i3gssyrrkxpr-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/b0xd0h3ia45mdr9648jx0sni9sh5s73s-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/cs39vvsivfr7mjdrgf8k72946gkfyfcb-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/1w4i6lkwgg929i8wh8x5gn5x6g02vpvq-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/8fz4c736732jvmzj8qgibap51q9g8rda-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/8cbdz45pdlqfac4srp9jyl3csl25g5cg-libXft-2.3.8/lib'),
          PosixPath('/nix/store/bj2q4q9iilfqqfaszy526q51l8r28sw3-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/5cjwaqn77lkcgy0k6qmqafalis1gnda8-pango-1.50.14/lib'),
          PosixPath('/nix/store/jw8naxzilngf37hjpi7lp87nryls412r-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/3jj0p2kz09sjdy79b9vcj0is8wygg44j-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib'),
          PosixPath('/nix/store/p5l5kh1mq97qvsd9xww7agf86x4g1dv1-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/7hq6hxkc9nlgz560gj4ga8by7qw6hj8w-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/rccxcsz0kd5c6k0sq1zr3bfdq0f75rm5-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/lwm2vf4i6zqpm7vzkc27i2bk04mpq6sa-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/xqvjw947dlsi2w38i0804hsgjmbgk7mp-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/8zkv8ylir9ydi2y45j21s7nq1gmxvdd5-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/1xiddaix84wwfjcxfdsdcm8whacw3sgs-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/9bn1s410yysh0l9wgfdi5p3p7w49sp50-cups-2.4.6/lib'),
          PosixPath('/nix/store/vdxbd9di4rzkg8q2inqdmww8lgc9h3ad-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/3a9yblyb4c00cgx6a2nzclcyjc9qkljh-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/jb7nacvnhac7p52mnjr171rk2kjh74yh-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/v553h3r3f0xqxpvb9pgzx006qrmmv12m-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fdgkgam7dgivvg4dzc12k3mlyx6sxrq5-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/wzdsbnv2ba3nj91aql8jjdddfmkkdh7h-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/75slks1wr3b3sxr5advswjzg9lvbv9jc-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/5rykrx2q8y58zkkpd5968iaprb33xa9l-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/vq039xns51anqyns9b6zpbxq03k556vv-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/37dfd0hjwi4n3ib76f247pih0baw0649-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/wl4nsypa8rz0vnh813bj5zm97qwsp58n-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/p2kg89fcwjgyqaa2xxr22i5pci0nz6b0-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/79qic7sy4c0hk42q73r5f5dqhx70v5xh-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/qa4flq9i2rnblqjfvx5ky243d9qjyd67-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/n8dryz4xf7ln028j37zapgzg4j47p743-gcc-12.3.0/lib'),
          PosixPath('/nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/qrvli4iq32xmvlq7iyga0ln7sar2gdvy-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/dzlydz2a1j51qcyyqcarwcl0rqi5ci29-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/9lhfjj5x77m9s1j15jr9fcn9lpfwi9fl-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/f4isky6zdbbb899chac6vhxhza9xzqaq-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/58l0v4k5jp78b023qpry4c43s4cpgl0w-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/5pgrlgvvjvxm9ps5mc0zjirpdiqbmrw9-nspr-4.35/lib'),
          PosixPath('/nix/store/3jvrpizv5fpsrfwjx4a42ag2533igrc6-nss-3.90-dev/lib'),
          PosixPath('/nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90/lib'),
          PosixPath('/nix/store/jmdzm8ma8mycj46vz5y4gsz82ky6574x-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/pyv1x511spx66ls3q84vhl75q6d4h6m6-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/9kk0f0zw0miimbrw7h9z4mga4frkyqk2-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/xzzfs1s7zdvi7iwq1mhbpz2gyivpmnd2-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/j9kfab63mcjd5qsk4b6cpapni4nllvs3-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/srrs7gn04rwa4f6zhsjkdacxydwrmzhj-attr-2.5.1/lib'),
          PosixPath('/nix/store/rmm9y0x8d0rjhy8szlf7jrzaxidaf51c-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/v7kbwinjn052c52aw7pzgnab8wzbhlsf-libcap-2.69/lib'),
          PosixPath('/nix/store/fd7n4swcdz16kp0klpv5kxzqrvl4ph5x-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib'),
          PosixPath('/nix/store/f48n9lrbaqbcxqz8imlvq3apa1sj0p60-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/5xx01m9hw51zd6pm1vp7rpdkp9fng4by-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/gsnmcfm9c5kgpz3m23r575pasi3dpq5q-util-linux-minimal-2.39.2-dev/lib'),
          PosixPath('/nix/store/935mr5rd6hbikhl0csif7jspk6fhx4cc-util-linux-minimal-2.39.2-bin/lib'),
          PosixPath('/nix/store/9lhvbvvm3s7kv7maak5vm7as6fwjgfa7-util-linux-minimal-2.39.2-lib/lib'),
          PosixPath('/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/sy4nc4zg7rw166fw0ars21ml79m6j5ad-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/zg2f63iw9ng90h016w227jk19i1akxxk-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/vkx5pzppws118lij4saw70sma2zm110q-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/wpbfrgfkm29f6cd2djjn3sw7xaw497wv-mesa-23.1.7-dev/lib'),
          PosixPath('/nix/store/lxhh9bp8zm6928vhlf82xv770x4vscsh-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/y8r1kk6mkr26sa5hxcabrqp9fyhspyyp-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gqvjgd5bw1b8835kr18hccqnsax4mack-mesa-23.1.7/lib'),
          PosixPath('/nix/store/c6592j81jqyd1n1fwhz35k5a7nbag3x2-unzip-6.0/lib'),
          PosixPath('/nix/store/c2hsi5zwgvm0zcs9izp85xqac360cli0-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/kjw72ar93v76b2f5lbffdszg34c3cjrz-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/fpbp6k3qawrh1lcyj0jcsgmfp8lw6v5d-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/kp4a9pl1z4cjn8xcwkm6zr5l0cvrqkjy-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/qcngy0qis2z619b65qs9vj5yrbnjlfqf-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/rln6hxz98q6mrr194ix1xczbsj3nfdcq-die-hook/lib'),
          PosixPath('/nix/store/pi20rm2hq7p2w3s56896sdb0yflpjzfx-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/aq1y5a7x6k1zmr4kn27fdkv86qnrvkxw-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/li0g8qzyk5gg6cn13lfx554j24ldlgb3-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/37ramfl74sikznihqcr1ahkfb1k20rzd-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/c0fdha4334wganpnf4k4kkskfix91k7x-expat-2.5.0/lib'),
          PosixPath('/nix/store/wsv1wwrazlb6bjszbfb91xq8h5z17ggk-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/n085g8g1zr0g89nx5xw7byhv5crb7c11-dbus-1.14.8/lib'),
          PosixPath('/nix/store/r42xpf7xnf38b7gky66ixrzzbfr12bgj-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/pcs65d7kzpd5dq3wm1nx99i3ax8y1dw6-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib'),
          PosixPath('/nix/store/iyv7fc6l0dnp1hd0pqwdypsa5ymnvy1x-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/xaz82jmpn8xj9y0v5jxxlrqrwpll832p-libffi-3.4.4/lib'),
          PosixPath('/nix/store/2556v76mb7wdjhfmw3s8shx4mnkp62h4-gettext-0.21.1/lib'),
          PosixPath('/nix/store/ra3a723sbfdy3dk6hsi38liin9lhvs0m-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/16d7k6ljgy635fz5jn1flnvpx1gnx9cp-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib'),
          PosixPath('/nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/ppaay3zm48dh5hwf3z3g6g8kwg6jfb1g-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/0ck6684pplzd5hqdig9xigzh79fx7pp4-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/i9qijis61wqpdcl8qapxn7fvim48wrqx-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/gklfy3bdws36icmbm5paybnn47dqc7n5-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/dwxydys9kcz5l2901asxdvh3qdh981b1-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/rmgpmxddh2hl3yl43f1kacrpd85cdrs4-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/hismndsm0gsgb4aqji6jqvd93m8djjsq-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/c0cvk07d05qa13jazzs7aiqb68szvdb8-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/ly50zpp657jp6wvs29abffnxx33ifafh-brotli-1.0.9/lib'),
          PosixPath('/nix/store/ir11qjrcmkb8d3c3rmd5xf3m1c0xflgm-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/dqhf4s5p6ds96kgqi1i4zr4pynz645p1-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/m4x37ybsl08x0iy7zd89z99286r79gij-freetype-2.13.1/lib'),
          PosixPath('/nix/store/svw2wwl8cyhfahhvrmrg82njrsv8g8m2-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/xczvj45dhvy3rhxsn542j0famdi0qggp-pixman-0.42.2/lib'),
          PosixPath('/nix/store/31v853584kpbas2l9z7h6fjsyb86r4qh-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/i577141cp6125c2cqbixnwz7gi5gvp3g-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/awykrmi3fmhm3k1si6akpn1rzqa14pnk-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/xlm5yy9iq15imz041rcfmfhjvrf5w1xy-libXau-1.0.11/lib'),
          PosixPath('/nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5/lib'),
          PosixPath('/nix/store/gl76pschcv7gp1bh4zxzncl9337w0jy8-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/qjn24hjipy8515qn431zmakhkjlhws3j-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/19smgh46055mbfshw1xsiv7n5xcx30g5-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15/lib'),
          PosixPath('/nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib'),
          PosixPath('/nix/store/rnz775l115hnrvqpxp231jfy68vfrpc6-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/1xjb8w2swhabdkmlbgi5pc3ra2fa6ix9-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/cgaf6pw8l72fdi1i2ljgm3r2flmm3fya-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/28mnqmy9dc5lyry186hx9y4rv84z7nxy-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/x4jnkjc5229rawl7kpdhnmyy25y67ssb-libGL-1.6.0/lib'),
          PosixPath('/nix/store/wg0c90d9clr6fpamjnlpbsmdzhn75l83-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/wvgr0hx42b3a4npxnmb8pi1ln9bsr1bz-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/hjic5yz9kb4h6dw2avw504z5j3fxgmjx-cairo-1.16.0/lib'),
          PosixPath('/nix/store/86b8xgf8hmmwn7da0m7fpql7dn0rihf1-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/vkwk38h0c1xz7ryd10r52691v6spfwsk-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/l0c92vrr2q0ndggvk3bwm6pwyh07g2zq-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/2c2n0813kyb08br33zlpg5kpxdk8wzgw-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/a62i3x8s3h4kn9k7kw1c3by30zwbgzgi-libdeflate-1.18/lib'),
          PosixPath('/nix/store/nvw39sigs6jh0yx3i354hkiwiqdz6j5s-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/53vpx6qxhq3h9r5nix41l9x0zwxxsdgz-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/br495zx8bp47sggqfqxmvr3riqwxsyij-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/aadhjv4gwgmdbivjgaaww1qxaqy2z644-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/b1rpgx8n48m6520gakkf9rsqf7kv7sra-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/kfrcs055nxbkwd6yy39h5xxyrj8wrb73-xz-5.4.4/lib'),
          PosixPath('/nix/store/w5anr082vj3md6n22y9lrw30ycqqd1kx-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/qrqvxkxb9mv85wkzlnjphi36z99c57j1-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/3kcrg03ascmnw1vq7qn06q8wvkwpvc9v-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/fv21svcl9cla13j11cjbsz8lqy05wjcb-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/d6d737r6c22vggd8whh6cls0gy79clni-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/x189cdvb0kham2iix774gh133f1mhv2p-libICE-1.1.1/lib'),
          PosixPath('/nix/store/j63y1h23gzdaaksb5rf3w8sjnmm7p881-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/blgc2716r83f3shjzaqrhb0q5nc4ia7l-libSM-1.2.4/lib'),
          PosixPath('/nix/store/5mz9xfpq79zv66bckzzg2kbq0lh6jk37-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/ja707h9nig3s3k1fp0zjf1kc4rwhhlb2-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/yf515ggg1sxf1f9ld7yx84l5pbh9cb9f-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/pcyhskflsx8h2h3161sfkw00bjd7wj8l-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/5sg0ymqvf7hjknb76rxhzk3zjpym573z-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/ki11nw5sq525iyizsfas4sii8ggabqrw-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/56ynm98wlvqawissk0z2z15vi3ad4g2c-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/27zclmm5dk0n7d3dl6252p4nzdnq8g47-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/xzl4m864j1gx8w735r8bgnyh53ghl621-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/2bg3x4i0qbpq9s6pif202jlfqmcjskhr-libXi-1.8.1/lib'),
          PosixPath('/nix/store/v93n4sqabws87nabg2c20nahq6jf4aqa-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/mb8dmfh437h2khnrdmv31rvi8r0gw5w0-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/f7i9kbnk8cr9b44ac0mwfrgfmww0jlbf-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/fh8y1x1bj8prw6ac05a5i3gssyrrkxpr-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/b0xd0h3ia45mdr9648jx0sni9sh5s73s-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/cs39vvsivfr7mjdrgf8k72946gkfyfcb-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/1w4i6lkwgg929i8wh8x5gn5x6g02vpvq-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/8fz4c736732jvmzj8qgibap51q9g8rda-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/8cbdz45pdlqfac4srp9jyl3csl25g5cg-libXft-2.3.8/lib'),
          PosixPath('/nix/store/bj2q4q9iilfqqfaszy526q51l8r28sw3-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/5cjwaqn77lkcgy0k6qmqafalis1gnda8-pango-1.50.14/lib'),
          PosixPath('/nix/store/jw8naxzilngf37hjpi7lp87nryls412r-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/3jj0p2kz09sjdy79b9vcj0is8wygg44j-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib'),
          PosixPath('/nix/store/p5l5kh1mq97qvsd9xww7agf86x4g1dv1-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/7hq6hxkc9nlgz560gj4ga8by7qw6hj8w-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/rccxcsz0kd5c6k0sq1zr3bfdq0f75rm5-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/lwm2vf4i6zqpm7vzkc27i2bk04mpq6sa-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/xqvjw947dlsi2w38i0804hsgjmbgk7mp-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/8zkv8ylir9ydi2y45j21s7nq1gmxvdd5-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/1xiddaix84wwfjcxfdsdcm8whacw3sgs-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/9bn1s410yysh0l9wgfdi5p3p7w49sp50-cups-2.4.6/lib'),
          PosixPath('/nix/store/vdxbd9di4rzkg8q2inqdmww8lgc9h3ad-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/3a9yblyb4c00cgx6a2nzclcyjc9qkljh-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/jb7nacvnhac7p52mnjr171rk2kjh74yh-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/v553h3r3f0xqxpvb9pgzx006qrmmv12m-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/fdgkgam7dgivvg4dzc12k3mlyx6sxrq5-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/wzdsbnv2ba3nj91aql8jjdddfmkkdh7h-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/75slks1wr3b3sxr5advswjzg9lvbv9jc-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/5rykrx2q8y58zkkpd5968iaprb33xa9l-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/vq039xns51anqyns9b6zpbxq03k556vv-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/37dfd0hjwi4n3ib76f247pih0baw0649-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/wl4nsypa8rz0vnh813bj5zm97qwsp58n-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/p2kg89fcwjgyqaa2xxr22i5pci0nz6b0-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/79qic7sy4c0hk42q73r5f5dqhx70v5xh-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/qa4flq9i2rnblqjfvx5ky243d9qjyd67-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/n8dryz4xf7ln028j37zapgzg4j47p743-gcc-12.3.0/lib'),
          PosixPath('/nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/qrvli4iq32xmvlq7iyga0ln7sar2gdvy-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/dzlydz2a1j51qcyyqcarwcl0rqi5ci29-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/9lhfjj5x77m9s1j15jr9fcn9lpfwi9fl-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/f4isky6zdbbb899chac6vhxhza9xzqaq-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/58l0v4k5jp78b023qpry4c43s4cpgl0w-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/5pgrlgvvjvxm9ps5mc0zjirpdiqbmrw9-nspr-4.35/lib'),
          PosixPath('/nix/store/3jvrpizv5fpsrfwjx4a42ag2533igrc6-nss-3.90-dev/lib'),
          PosixPath('/nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90/lib'),
          PosixPath('/nix/store/jmdzm8ma8mycj46vz5y4gsz82ky6574x-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/pyv1x511spx66ls3q84vhl75q6d4h6m6-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/9kk0f0zw0miimbrw7h9z4mga4frkyqk2-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/xzzfs1s7zdvi7iwq1mhbpz2gyivpmnd2-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/j9kfab63mcjd5qsk4b6cpapni4nllvs3-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/srrs7gn04rwa4f6zhsjkdacxydwrmzhj-attr-2.5.1/lib'),
          PosixPath('/nix/store/rmm9y0x8d0rjhy8szlf7jrzaxidaf51c-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/v7kbwinjn052c52aw7pzgnab8wzbhlsf-libcap-2.69/lib'),
          PosixPath('/nix/store/fd7n4swcdz16kp0klpv5kxzqrvl4ph5x-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib'),
          PosixPath('/nix/store/f48n9lrbaqbcxqz8imlvq3apa1sj0p60-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/5xx01m9hw51zd6pm1vp7rpdkp9fng4by-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/gsnmcfm9c5kgpz3m23r575pasi3dpq5q-util-linux-minimal-2.39.2-dev/lib'),
          PosixPath('/nix/store/935mr5rd6hbikhl0csif7jspk6fhx4cc-util-linux-minimal-2.39.2-bin/lib'),
          PosixPath('/nix/store/9lhvbvvm3s7kv7maak5vm7as6fwjgfa7-util-linux-minimal-2.39.2-lib/lib'),
          PosixPath('/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/sy4nc4zg7rw166fw0ars21ml79m6j5ad-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/zg2f63iw9ng90h016w227jk19i1akxxk-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/vkx5pzppws118lij4saw70sma2zm110q-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/wpbfrgfkm29f6cd2djjn3sw7xaw497wv-mesa-23.1.7-dev/lib'),
          PosixPath('/nix/store/lxhh9bp8zm6928vhlf82xv770x4vscsh-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/y8r1kk6mkr26sa5hxcabrqp9fyhspyyp-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/gqvjgd5bw1b8835kr18hccqnsax4mack-mesa-23.1.7/lib')],
 'paths': [PosixPath('/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib'),
                          PosixPath('/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib')]}
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib
    libXext.so.6 -> found: /nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib:/nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5/lib:/nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib:/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib:/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib:/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib:/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib
setting interpreter of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib:/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib:/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib:/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib:/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/code
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgio-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libnss3.so -> found: /nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90/lib
    libsmime3.so -> found: /nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90/lib
    libnspr4.so -> found: /nix/store/5pgrlgvvjvxm9ps5mc0zjirpdiqbmrw9-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/wsv1wwrazlb6bjszbfb91xq8h5z17ggk-dbus-1.14.8-lib/lib
    libdrm.so.2 -> found: /nix/store/vkx5pzppws118lij4saw70sma2zm110q-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/vdxbd9di4rzkg8q2inqdmww8lgc9h3ad-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/5cjwaqn77lkcgy0k6qmqafalis1gnda8-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/hjic5yz9kb4h6dw2avw504z5j3fxgmjx-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib
    libXcomposite.so.1 -> found: /nix/store/pcyhskflsx8h2h3161sfkw00bjd7wj8l-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/27zclmm5dk0n7d3dl6252p4nzdnq8g47-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/yf515ggg1sxf1f9ld7yx84l5pbh9cb9f-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/mb8dmfh437h2khnrdmv31rvi8r0gw5w0-libXrandr-1.5.3/lib
    libgbm.so.1 -> found: /nix/store/gqvjgd5bw1b8835kr18hccqnsax4mack-mesa-23.1.7/lib
    libexpat.so.1 -> found: /nix/store/c0fdha4334wganpnf4k4kkskfix91k7x-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15/lib
    libxkbcommon.so.0 -> found: /nix/store/gj8rdi3zrgvxxdrpvpffjql8kb3cm9lj-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/f4isky6zdbbb899chac6vhxhza9xzqaq-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib:/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib:/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib:/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib:/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode:/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib:/nix/store/wdwpjj3mh1p9av2d0px2c2d3l14jzj0i-nss-3.90/lib:/nix/store/5pgrlgvvjvxm9ps5mc0zjirpdiqbmrw9-nspr-4.35/lib:/nix/store/9c9zmrcn9sbmiwq842q3y16xk95s846r-at-spi2-core-2.48.3/lib:/nix/store/wsv1wwrazlb6bjszbfb91xq8h5z17ggk-dbus-1.14.8-lib/lib:/nix/store/vkx5pzppws118lij4saw70sma2zm110q-libdrm-2.4.115/lib:/nix/store/vdxbd9di4rzkg8q2inqdmww8lgc9h3ad-gtk+3-3.24.38/lib:/nix/store/5cjwaqn77lkcgy0k6qmqafalis1gnda8-pango-1.50.14/lib:/nix/store/hjic5yz9kb4h6dw2avw504z5j3fxgmjx-cairo-1.16.0/lib:/nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib:/nix/store/pcyhskflsx8h2h3161sfkw00bjd7wj8l-libXcomposite-0.4.6/lib:/nix/store/27zclmm5dk0n7d3dl6252p4nzdnq8g47-libXdamage-1.1.6/lib:/nix/store/5wvz9431cdblb0jvzywk240i9kvffl8q-libXext-1.3.5/lib:/nix/store/yf515ggg1sxf1f9ld7yx84l5pbh9cb9f-libXfixes-6.0.1/lib:/nix/store/mb8dmfh437h2khnrdmv31rvi8r0gw5w0-libXrandr-1.5.3/lib:/nix/store/gqvjgd5bw1b8835kr18hccqnsax4mack-mesa-23.1.7/lib:/nix/store/c0fdha4334wganpnf4k4kkskfix91k7x-expat-2.5.0/lib:/nix/store/ir5iy6226s3yd7al697j20082q45242a-libxcb-1.15/lib:/nix/store/gj8rdi3zrgvxxdrpvpffjql8kb3cm9lj-libxkbcommon-1.5.0/lib:/nix/store/f4isky6zdbbb899chac6vhxhza9xzqaq-alsa-lib-1.2.9/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib:/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib:/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib:/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib:/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib:/nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib:/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib:/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib:/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib:/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib:/nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/sk3yadd1ah9qw0n6k4zgigw6k93hc1gr-libX11-1.8.6/lib:/nix/store/snp5wk34rz82n9y018gv7jxxsfr5j1zp-libxkbfile-1.1.2/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/hl36mh6qdb8a7ymhql4qmfza3cdr24in-glib-2.76.4/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/fmacx5g864g6890g5agw2f49qmh10w9x-libkrb5-1.20.1/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/rjz12jr6wa46vcaj7v2nsi2x17jibipm-systemd-253.6/lib:/nix/store/flpxzyk5xp3lbhv5skifh62l1l6q02q3-fontconfig-2.14.2-lib/lib:/nix/store/sh1p09id1rh2bc31ifcqh4avgzkwsnln-libdbusmenu-glib-16.04.0/lib:/nix/store/h49c512ci9m7bja7zhaz6y1ib38b9cs9-wayland-1.22.0/lib:/nix/store/gfbqhflkbz4g3an5wlzacs23gkcrrjw8-libsecret-0.20.5/lib:/nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib:/nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib:/nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/2n0p9pll8h9apmkis2xa44kjjghyj8dv-vscode-1.82.2
```
