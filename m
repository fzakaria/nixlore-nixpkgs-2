From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.80.0 -> 1.80.1
Date: Sat, 15 Jul 2023 00:23:53 +0000
Message-ID: <243560.c1636581615@nixpkgs.nixlore.dev>
In-Reply-To: <243560@nixpkgs.nixlore.dev>
References: <243560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243560#issuecomment-1636581615
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/wxzggmv399445s13psnqh3xzni91sgd5-code-url-handler.desktop.drv
  /nix/store/xjq7rcl53439ifjg6ybd7v68cz8xl6sa-VSCode_1.80.1_linux-x64.tar.gz.drv
  /nix/store/yjak5ykvb6v0l8rq9apbap9ypvzx19pi-code.desktop.drv
  /nix/store/rmck308azj1rkgx888r4g1r5s8d2bsih-vscode-1.80.1.drv
these 217 paths will be fetched (82.86 MiB download, 420.42 MiB unpacked):
  /nix/store/k722plplq279zslc0s7nibk3kc7jdldg-alsa-lib-1.2.9
  /nix/store/1cmgydaldy7zralnriy75iq0ygv0c70d-alsa-lib-1.2.9-dev
  /nix/store/hwm9afrrd6059cjhj9hjpb9whq7mlsnc-alsa-topology-conf-1.2.5.1
  /nix/store/s3bj2gdflmqbf466i083dmyqc9xg90is-alsa-ucm-conf-1.2.9
  /nix/store/zhk4yms6pqc5alpp4smcavycihbpfvy7-asar-3.2.0
  /nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3
  /nix/store/ggbfzc01c3ndj274prpknfr4jm3b99s3-at-spi2-core-2.48.3-dev
  /nix/store/8i2m3yvrfrf4c5yv8is2akgyb09p9kgf-attr-2.5.1-bin
  /nix/store/wxsp2rzmvn9vjsymm9zfbdn8r9brssd9-attr-2.5.1-dev
  /nix/store/51grk0qrjcs7gcgjfqmc9s6wm0yjlx5b-auto-patchelf-hook
  /nix/store/w86k6jm7m51v813f8crvdyz688qwy91i-avahi-0.8
  /nix/store/cq6b7sg86m9ddvn4692kfh5j6rs50pl7-binutils-wrapper-2.40
  /nix/store/isbmyzm2shmp0wsjr4cy45v2i58h2zvw-bzip2-1.0.8-dev
  /nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0
  /nix/store/rsw4ri8025jgln8vpsrmg82bzgbcw3zr-cairo-1.16.0-dev
  /nix/store/7xlc4bnn6352x5m24zm712s6cka44hwr-cryptsetup-2.6.1
  /nix/store/fpmaxm33jd66vdlf175rqrlyf33ynh7y-cups-2.4.5
  /nix/store/c2l2f6qf0kdazf0z55mj62p5300v3l1b-cups-2.4.5-dev
  /nix/store/pqj0r69mfgkd2kk3a1m95sjx891ym5a8-cups-2.4.5-lib
  /nix/store/23k28h2cwwcz5k35qql6jf5ag1h8mc5l-curl-8.1.1
  /nix/store/x5l03dridbdifpzkx84b5hkn9805gvqj-curl-8.1.1-bin
  /nix/store/6rabfa0fqjyz886q763vnpc8bb11j8h4-curl-8.1.1-dev
  /nix/store/m19kgkzy6mg2r1yvl3cci9252nfn1516-curl-8.1.1-man
  /nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8
  /nix/store/bxy745kyb1fwhpfkiaaz3wgvpkpvwcpq-dbus-1.14.8-dev
  /nix/store/692cfd3dd89y43ppbqgdfmymv7aazaq5-dbus-1.14.8-lib
  /nix/store/rnb4c9f217ak6xwxlfqlfw0avvhclxlw-dconf-0.40.0-lib
  /nix/store/64bmzwskhrgr1pykxqfb24mjfbs1i5xk-dejavu-fonts-minimal-2.37
  /nix/store/jml1qlwwqgl4n6id7s836vvrjqr5vzxi-desktop-file-utils-0.26
  /nix/store/ydm8jb34pxkgjvg0spxqx4xy1fb4k45a-die-hook
  /nix/store/b325d4w0wwm4bnhz7gfz81nv6kcndcv2-dns-root-data-2019-01-11
  /nix/store/i59h6pqnqsfffp03dk0plvpq798ymhan-elfutils-0.189
  /nix/store/g5ykqf2b1xc4qpwqdsbbpi9hfd7apzza-expand-response-params
  /nix/store/9714v7c4cgpm4yqcyqk6n9xw9iq3a1bs-expat-2.5.0-dev
  /nix/store/mj6c9ql3jvwlci2vd6smhx3b518jw1ni-fontconfig-2.14.2
  /nix/store/2ia8gyx95fsg07y9k2k35xlq9lvdymwz-fontconfig-2.14.2-bin
  /nix/store/jir0rqbcy0d9qr9kf5cwf2yphql4ykyw-fontconfig-2.14.2-dev
  /nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib
  /nix/store/7y7wnzsnqcznpy59xakmcslklm5viqw1-freetype-2.13.0
  /nix/store/n2g3xblaz1k4civv1z6hhm1nsmp3m17p-freetype-2.13.0-dev
  /nix/store/v782rrhxbvfjih3j3syxdsdb9ka4wgvf-fribidi-1.0.13
  /nix/store/nvnwn29jwmjax1idqmrabr724dg4wr8m-fribidi-1.0.13-dev
  /nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10
  /nix/store/q0hg0951w1dv9y40m9ggln8phwil6lxc-gdk-pixbuf-2.42.10-dev
  /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3
  /nix/store/7k5ycffnnkghisa76xrk7j9kgy0vhj5a-glib-2.76.3-bin
  /nix/store/hdc4ika0mb1cv0cf6dchwxbr004rc50i-glib-2.76.3-dev
  /nix/store/qzkn2w601h2plgbgf311l648avhgxr9q-glibc-iconv-2.37
  /nix/store/dy8p07vrrhdgpnl45xz9c0k0didbikdh-gmp-with-cxx-6.2.1-dev
  /nix/store/244hxariad3w6wr94cipqwns6mgl2610-gnupg-2.4.0
  /nix/store/5qnz1m9v47wxf9s5nrhqgx43bad7bh4f-gnutls-3.8.0
  /nix/store/j0kylsmynjnydadybqdhx075n1bkiah7-gobject-introspection-1.76.1
  /nix/store/plhx8b1y0sz1g1rwh269iassscs2iqxn-graphite2-1.3.14
  /nix/store/hyns944pqgblw4icskylvlpm5krmfvcr-graphite2-1.3.14-dev
  /nix/store/s2bxq8qkwaw0jri2chpk96rwig1ckwbj-gsettings-desktop-schemas-44.0
  /nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38
  /nix/store/7v1pl081h6hpi462p5vw1zrmdqyhxg53-gtk+3-3.24.38-dev
  /nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0
  /nix/store/6hkdabzyqhyq5ypq4c9b2cibr1d1zg1s-harfbuzz-7.3.0-dev
  /nix/store/f1qhx09f0gvl408k4l97f93m7ybic0dy-hwdata-0.371
  /nix/store/xkw42593wmlxglrg3nyxb9yklv74ag1i-icu4c-73.2
  /nix/store/3wg6vij25yl0xg5mxjbsb7w0qd65m8zf-icu4c-73.2-dev
  /nix/store/35wbaxhhfvsqh11gsq653cmb2f6m6i00-iptables-1.8.9
  /nix/store/krzndkp24qnsk93jr2vn8an28q7cxhf5-iso-codes-4.11.0
  /nix/store/g5r6ba8zqh8kn4mjf6cg6d1is9q1qgdc-json-c-0.16
  /nix/store/gillkja3nw8h5yxyn2g1cbcf188p5pfa-json-glib-1.6.6
  /nix/store/rwhr653pnlaw4dc106apqfmvprw2hk22-libGL-1.6.0
  /nix/store/42jx72681qzliic0xsjhvx24cil2gapk-libGL-1.6.0-dev
  /nix/store/qckyrf6wkm051x2n66nlr17kpvdg1j7a-libICE-1.0.10
  /nix/store/s3f67kvsn55rxp2rc98xv0hkq364yci1-libICE-1.0.10-dev
  /nix/store/z75hj377vqc025q2qyyaaxzc6cbqa6nh-libSM-1.2.3
  /nix/store/kl55wj6qc3v481jsgvzm5w2csnhm84zf-libSM-1.2.3-dev
  /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6
  /nix/store/jyxf8cjbj3nzh00x48nfram79i63chdi-libX11-1.8.6-dev
  /nix/store/0yas1y982pxy9l4c18n7v4gznmqr7gvx-libXScrnSaver-1.2.3
  /nix/store/sd7f8jc360w6wbgnrbi0vk6wfjzhbgbi-libXau-1.0.9
  /nix/store/gj8i21xx87ip9b971j2d1m0rmrzyhbir-libXau-1.0.9-dev
  /nix/store/ixfgfdp4jz8cir2wwdlakx6sfhjfyy1s-libXcomposite-0.4.5
  /nix/store/c2049ils4wk1q7b2rwxn4gpw6kxxg2ys-libXcomposite-0.4.5-dev
  /nix/store/29zrpf3c54d5zs1hj7bdzf97l9m2ay6h-libXcursor-1.2.0
  /nix/store/rxdwv1m26wrjkh3jmvarrnw1yp4b16js-libXcursor-1.2.0-dev
  /nix/store/8n2m8r6ngqh62lay9ib7cc2vzj3vy9sm-libXdamage-1.1.5
  /nix/store/0k2c8vngzibhwivijc0v5rn1q33xmf5p-libXdamage-1.1.5-dev
  /nix/store/fyfh4glgcyx9yhz9q1ffy7z216613fq1-libXdmcp-1.1.3
  /nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4
  /nix/store/qd14wrazwcspjv3q65vgh35pl7b8nifq-libXext-1.3.4-dev
  /nix/store/b2kffzcgpfk7yvfyk28f797csrl2czyq-libXfixes-6.0.0
  /nix/store/f8slkh9815gsnqcll3xkhd6m3sn1mwy7-libXfixes-6.0.0-dev
  /nix/store/pfllvzhmc2dck2418f0xg3s27mlzcyrc-libXft-2.3.6
  /nix/store/1nzvjrnfzmn40msycxp72zn5dvjir1h2-libXft-2.3.6-dev
  /nix/store/xgl3grkj8q02q8g8zqmsspm9dkgj080l-libXi-1.8
  /nix/store/rprpmrpqi61yx8a26iwb8fgv05bs321y-libXi-1.8-dev
  /nix/store/b4ycq8f1z1czksd86bwzh8kfrmpr5sxi-libXinerama-1.1.4
  /nix/store/z2f7a60y9c764mkl2prfjflvbgvkm1x6-libXinerama-1.1.4-dev
  /nix/store/rss1lj5wwjccqp66q0hxaw2i6h7yszb9-libXrandr-1.5.2
  /nix/store/waw3nikdpdzhhs5q12s69sx96qgzg6ny-libXrandr-1.5.2-dev
  /nix/store/wzqvi9myzjfpilb04nhi05l6b5j4n4g0-libXrender-0.9.10
  /nix/store/4gpinwwdqhi927xkrfpr1hvdd56baxgk-libXrender-0.9.10-dev
  /nix/store/r329iys1g5v1r601aq605p1vfjhixdpc-libXtst-1.2.3
  /nix/store/jk0f1kn949w1j9mn37z3xrpwah5ar71x-libXxf86vm-1.1.5
  /nix/store/ijp95hr3nfmnb49a3dhycj2jf6mx1dbl-libXxf86vm-1.1.5-dev
  /nix/store/yicbcs50jgm8ic9v06pcz2f47m2kncp0-libapparmor-3.1.5
  /nix/store/6jgz1fhk8hc53wlsa8axi48i7x38441d-libargon2-20190702
  /nix/store/qsqpkbx3lq4xmagi7h20pflpxr8sv1af-libassuan-2.5.5
  /nix/store/hk5hd5qyxb2vl5d9lam3j8xix45c4dv9-libbpf-1.2.0
  /nix/store/70j4l1308cm010b2xkmyzfihxn0nng19-libcap-2.69
  /nix/store/p691jsa2ilmqx4q0lfzhb74dkpzmfary-libcap-2.69-dev
  /nix/store/9xx5wbmswix384yyv2vkfa3cv57dngmv-libcbor-unstable-2023-01-29
  /nix/store/2kzzi4shn025zylfggggwzsryqs6avpp-libdaemon-0.14
  /nix/store/h64b677665mh2k66kchr0kvgbjlsadxf-libdatrie-2019-12-20-lib
  /nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0
  /nix/store/zwkr4kjcjs213pw9mhzi46bzlw6qwxzq-libdeflate-1.18
  /nix/store/3fb92f7hb90llj9dwydx6l8ds4s6v9ry-libdrm-2.4.115
  /nix/store/5cwzr6p1dybmaaas5s78wyry8scbnnnr-libdrm-2.4.115-bin
  /nix/store/gkax2qjhy3b6cvwzgbr8j0ssidg9ygnh-libdrm-2.4.115-dev
  /nix/store/hsg06rkbfyjjnazkv4qp44dzwgbbwzip-libelf-0.8.13
  /nix/store/syjx2w4kfvnw13rgjycr2kxx3v48zpjk-libepoxy-1.5.10
  /nix/store/p0qxzjnw103fvanm4iwcwz4lxdkp7bp9-libevent-2.1.12
  /nix/store/wxyh848a6xcqy2v8727vcwspri53pqwi-libffi-3.4.4-dev
  /nix/store/iavr7cwxzqyv60gshhr54zd9141jvbd5-libfido2-1.13.0
  /nix/store/yqrjnp7b4s2746c3h7jh5zgac3iv2igg-libgcrypt-1.10.2
  /nix/store/4a2wldbmd9pmnkkv3ayn6gzl2hj2v2xh-libglvnd-1.6.0
  /nix/store/b9lmdkxpvgkj6zc956fvhshzisqpi767-libglvnd-1.6.0-dev
  /nix/store/01dw7p6dm166qxydpvzl9609b4kd4bl4-libgpg-error-1.47
  /nix/store/vf0pajbs76c6y0n0426v5jfm0rs60zbd-libgpg-error-1.47-dev
  /nix/store/yxgca61a6rwhdhpbh966r8v0hzvfsyzj-libjpeg-turbo-2.1.5.1
  /nix/store/q4ipcwm8a9s2l04adclx7d974pqy6p6i-libjpeg-turbo-2.1.5.1-bin
  /nix/store/qizdmm43xi65mdngal8bpbpqcdc8290d-libjpeg-turbo-2.1.5.1-dev
  /nix/store/2qlh92073il1d4qcpl85m93c00gdl19v-libkrb5-1.20.1
  /nix/store/7zxhdamwxf5npml7dqqnzbgh53kbyla2-libkrb5-1.20.1-dev
  /nix/store/2fwqx6b9255230k73nds1y5bh5lpv9g5-libmicrohttpd-0.9.71
  /nix/store/ndbab2z9d2jv5m2zdvv4khw9gyx68gs9-libmnl-1.0.5
  /nix/store/74slss0m3yc27rifjhbmxx8qw4hms95d-libnetfilter_conntrack-1.0.9
  /nix/store/2j28inaq3lplghjlg4xnrgwyld93rp0k-libnfnetlink-1.0.2
  /nix/store/w9kaj51pvq7fj5311wjav6wkqaipig24-libnftnl-1.2.5
  /nix/store/fpfpnn6qf0nlmzba81jgswjkz7s3aa5v-libnl-3.7.0
  /nix/store/c716v2mwsja41hmdnwwhbp2zpvw9xbg4-libnotify-0.8.2
  /nix/store/xv9a5r1c4qwi99gjp63ldbpi20dn3hfi-libnotify-0.8.2-dev
  /nix/store/z6m0hafmdj3lq42aya368n8sph2sbd07-libpaper-1.1.28
  /nix/store/p39gq35lgim5z21b8y7ib8zbjs0l4j5w-libpcap-1.10.4
  /nix/store/fgr4i8c6aki429dak5l9gi4icb71l0am-libpciaccess-0.16
  /nix/store/m9dqylpdc52yw6mg6sq88w6zwfs6dw87-libpng-apng-1.6.39
  /nix/store/z96jh9ag5b3565lwwb5chjb9bfp5i2qv-libpng-apng-1.6.39-dev
  /nix/store/wh8rac5jdjjf8zn838w9crh4254ic5fi-libpsl-0.21.2
  /nix/store/gr3i70ra2bgyv5k905n3xlibzq7m9qja-librsvg-2.55.1
  /nix/store/db7ix62fx4nvr9j1fjdvnznl2npff4pr-librsvg-2.55.1-dev
  /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5
  /nix/store/1b3r0mimglc77w3gnrxiih69i3pqfy72-libsecret-0.20.5-dev
  /nix/store/hyv940pqmdr8m9iz2s8dsyzpg1r2llh0-libselinux-3.3
  /nix/store/p7868g6sdqjx7ikmvdkdmyr392d26y8l-libsoup-2.74.3
  /nix/store/3p2aqrwk6j9kzis9nz9rl88l9cndg8lw-libsoup-3.4.2
  /nix/store/4s3nvyc2rv5c4gqf72nlp3k3a5bk4zzv-libssh2-1.11.0
  /nix/store/d20qy6pzmflmz92nbi55pvp5g0nsifnz-libssh2-1.11.0-dev
  /nix/store/fcbwd075adxbr5rwgfg978pslhz6ngq1-libtasn1-4.19.0
  /nix/store/g4smc26fkb43kffjr8bpddf055x7jwap-libthai-0.1.29
  /nix/store/j7zyv8fn0g2kb4bpa9li7i7akpkp07jw-libtiff-4.5.0
  /nix/store/lq6nx4w76nca546rxqc6jgnhm4vc54jd-libtiff-4.5.0-bin
  /nix/store/34rr5nvgljsc4bi3mxjxg8abmjr1f7hn-libtiff-4.5.0-dev
  /nix/store/ppm32xjpmwr0b4khwmw0l9q41fmyl2nq-libusb-1.0.26
  /nix/store/rqlzd7406chf7kn5l63jwn1l7zmr20gx-libuv-1.45.0
  /nix/store/s07r6xfz17blmihln9rb4zhrd0bb6vz1-libuv-1.45.0-dev
  /nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14
  /nix/store/3q1k18v8aa6mxs538bha4ry0mp3m321l-libxcb-1.14-dev
  /nix/store/fssi1gil411dkarbdh086p03yww64lfp-libxkbcommon-1.5.0
  /nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0
  /nix/store/vwvnldg7xfcmckn1qxl8b7knr1y1d46z-libxkbfile-1.1.0-dev
  /nix/store/20gd32zzr93v7x2cicf12bhhh84h3nya-libxshmfence-1.3
  /nix/store/rc7f1r8k1c39pcj006khx15yjyf8ilv9-libxshmfence-1.3-dev
  /nix/store/in3cwyv0p2lw6kplwi619mbrc8l9rbnm-lvm2-2.03.21-lib
  /nix/store/7s1nk61vgfnfw8a1cb5f9pchf2r63izr-make-shell-wrapper-hook
  /nix/store/y5l4ajcpvja9jky9fn4781g4ngh9g6np-mesa-23.1.3
  /nix/store/1yrqqryd811zamfb16n3500rymlib5kg-mesa-23.1.3-dev
  /nix/store/fnnx7y2qklglc4jvyfi61agl9sxhim6f-mirrors-list
  /nix/store/dyvd48ni9p15y7hvyv4za1gqgpmc902r-nettle-3.9.1
  /nix/store/024b2716rn39gx66bb7cjrsc4smskdmy-nghttp2-1.51.0
  /nix/store/bv9rpmzrpfwv04gbsnllciw525jxl1la-nghttp2-1.51.0-bin
  /nix/store/bpccs1i01n8l2am4q85ixddaw4iy51pq-nghttp2-1.51.0-dev
  /nix/store/jki2hdv2av5x1n5mpydxx1c9xmk7j21m-nghttp2-1.51.0-lib
  /nix/store/l43bdmxxlkrzwic3q24ik366qyqg3s1g-nodejs-18.16.1
  /nix/store/nhr9q8zhl8hkg6dziyhz5zdipqxf19f9-npth-1.6
  /nix/store/x6vs5gcfndk3wyf91kgclyywyrdnskhh-nspr-4.35
  /nix/store/3raimy4m1bdcnc4198ypniqwn6qbxl8z-nspr-4.35-dev
  /nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4
  /nix/store/9lxvsfg2kyydxcbbvpglmy00dl7p3lny-nss-3.79.4-dev
  /nix/store/za3yazwb4pwnrxbqcm40kcsn6v54wcmf-openssl-3.0.9
  /nix/store/p1plgin34s1kj4vh69knfykhpdnjj8bm-openssl-3.0.9-bin
  /nix/store/4yl0xdrgc9w6vq3igh1zghf8fsriw8hr-openssl-3.0.9-dev
  /nix/store/30g855n3n4llxsbhhg26zp26pxkfd636-p11-kit-0.24.1
  /nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14
  /nix/store/8bm5r44msd31pwicripmwd13ib9mxav0-pango-1.50.14-bin
  /nix/store/j7a5d90sawr5qcs6rq7rm6lwd5xxv776-pango-1.50.14-dev
  /nix/store/a8bmk817pz0qyqzbw69d9fs61ckl7bys-pcre-8.45
  /nix/store/119gzqcj6byxkd85wf495s7sycrvzbgi-pcsclite-1.9.5
  /nix/store/jjd4z18grhky6lh8n463v648nnf5628b-pixman-0.42.2
  /nix/store/a410hs32xdxpwy3j4rsc8nqnsxbfsnnv-publicsuffix-list-unstable-2023-02-16
  /nix/store/7lcrbiqmwxsipc6z1rb5ggqfjp1zgsxd-python3-3.10.12-env
  /nix/store/5kghq9393la8x9xrjn3n5x2mcs4qshr1-python3.10-pyelftools-0.29
  /nix/store/dgqvy2m5ddpq0c01kjpzwgay706ca9wv-ripgrep-13.0.0
  /nix/store/iq9xfxpyn2xphkydhmk8nk773z2qxy03-shared-mime-info-2.2
  /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5
  /nix/store/5vx779yqkxaysv48gicwlgv0ippbrhc4-systemd-253.5-dev
  /nix/store/sqxzbyg0ynchibi5x8y22yj5313vmqq8-tpm2-tss-3.2.0
  /nix/store/5ab5ag1k3y7gqcvkhynka6m1w3gkw36k-tracker-3.5.1
  /nix/store/p658bq1n1biz2ciz5g5g049ikp8kybln-unbound-1.17.1-lib
  /nix/store/kvwa01jm1pflgikh4z8sp4pbzbwp1pbp-unzip-6.0
  /nix/store/hs6gy9kwpa7792v77ikzn3253f24cajs-util-linux-minimal-2.39
  /nix/store/9i2y86r8s338bs1hc2fw9c1wqqll67zk-util-linux-minimal-2.39-dev
  /nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0
  /nix/store/z3r3zf78a94cb69s7vba4jz8cjqv7zp8-wayland-1.22.0-bin
  /nix/store/hlvpr13n4zilbwfibphqgfgl1jmkhrbg-wayland-1.22.0-dev
  /nix/store/n1bzn860c28krlpaa29xbnp1ngvncnp0-wayland-protocols-1.31
  /nix/store/3mll2msvyar981irxpj29vak9n33v2gj-wrap-gapps-hook
  /nix/store/flxd58q0xazb7ybl5175yz5lhj90q0dm-xcb-util-0.4.1
  /nix/store/d1jbygs6hcn6dysk706i9zf07yd18wmr-xcb-util-0.4.1-dev
  /nix/store/r9kk65vf0gjp03l8abv0yzfq34mz9vad-xkeyboard-config-2.33
  /nix/store/zk9v0nr5zdfi1ybkhcfifmxsng7hfl23-xorgproto-2021.5
  /nix/store/6na552yzwml88j8g5vqf5h9ir3vw8myi-xz-5.4.3-dev
copying path '/nix/store/64bmzwskhrgr1pykxqfb24mjfbs1i5xk-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/s2bxq8qkwaw0jri2chpk96rwig1ckwbj-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n1bzn860c28krlpaa29xbnp1ngvncnp0-wayland-protocols-1.31' from 'https://cache.nixos.org'...
copying path '/nix/store/hs6gy9kwpa7792v77ikzn3253f24cajs-util-linux-minimal-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/b325d4w0wwm4bnhz7gfz81nv6kcndcv2-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/s3bj2gdflmqbf466i083dmyqc9xg90is-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/9714v7c4cgpm4yqcyqk6n9xw9iq3a1bs-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dgqvy2m5ddpq0c01kjpzwgay706ca9wv-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hwm9afrrd6059cjhj9hjpb9whq7mlsnc-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kvwa01jm1pflgikh4z8sp4pbzbwp1pbp-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ydm8jb34pxkgjvg0spxqx4xy1fb4k45a-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/zk9v0nr5zdfi1ybkhcfifmxsng7hfl23-xorgproto-2021.5' from 'https://cache.nixos.org'...
copying path '/nix/store/krzndkp24qnsk93jr2vn8an28q7cxhf5-iso-codes-4.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/isbmyzm2shmp0wsjr4cy45v2i58h2zvw-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i59h6pqnqsfffp03dk0plvpq798ymhan-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/m19kgkzy6mg2r1yvl3cci9252nfn1516-curl-8.1.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/8i2m3yvrfrf4c5yv8is2akgyb09p9kgf-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mj6c9ql3jvwlci2vd6smhx3b518jw1ni-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g5ykqf2b1xc4qpwqdsbbpi9hfd7apzza-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/dy8p07vrrhdgpnl45xz9c0k0didbikdh-gmp-with-cxx-6.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v782rrhxbvfjih3j3syxdsdb9ka4wgvf-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/qzkn2w601h2plgbgf311l648avhgxr9q-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/f1qhx09f0gvl408k4l97f93m7ybic0dy-hwdata-0.371' from 'https://cache.nixos.org'...
copying path '/nix/store/k722plplq279zslc0s7nibk3kc7jdldg-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/plhx8b1y0sz1g1rwh269iassscs2iqxn-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/g5r6ba8zqh8kn4mjf6cg6d1is9q1qgdc-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/xkw42593wmlxglrg3nyxb9yklv74ag1i-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qckyrf6wkm051x2n66nlr17kpvdg1j7a-libICE-1.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/sd7f8jc360w6wbgnrbi0vk6wfjzhbgbi-libXau-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/fyfh4glgcyx9yhz9q1ffy7z216613fq1-libXdmcp-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6jgz1fhk8hc53wlsa8axi48i7x38441d-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/cq6b7sg86m9ddvn4692kfh5j6rs50pl7-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/yicbcs50jgm8ic9v06pcz2f47m2kncp0-libapparmor-3.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/70j4l1308cm010b2xkmyzfihxn0nng19-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/hk5hd5qyxb2vl5d9lam3j8xix45c4dv9-libbpf-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wxsp2rzmvn9vjsymm9zfbdn8r9brssd9-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9xx5wbmswix384yyv2vkfa3cv57dngmv-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/nvnwn29jwmjax1idqmrabr724dg4wr8m-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2kzzi4shn025zylfggggwzsryqs6avpp-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hyns944pqgblw4icskylvlpm5krmfvcr-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1cmgydaldy7zralnriy75iq0ygv0c70d-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gj8i21xx87ip9b971j2d1m0rmrzyhbir-libXau-1.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h64b677665mh2k66kchr0kvgbjlsadxf-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/s3f67kvsn55rxp2rc98xv0hkq364yci1-libICE-1.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z75hj377vqc025q2qyyaaxzc6cbqa6nh-libSM-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/zwkr4kjcjs213pw9mhzi46bzlw6qwxzq-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/hsg06rkbfyjjnazkv4qp44dzwgbbwzip-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/p0qxzjnw103fvanm4iwcwz4lxdkp7bp9-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/01dw7p6dm166qxydpvzl9609b4kd4bl4-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/wxyh848a6xcqy2v8727vcwspri53pqwi-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p691jsa2ilmqx4q0lfzhb74dkpzmfary-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ndbab2z9d2jv5m2zdvv4khw9gyx68gs9-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/yxgca61a6rwhdhpbh966r8v0hzvfsyzj-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2j28inaq3lplghjlg4xnrgwyld93rp0k-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2qlh92073il1d4qcpl85m93c00gdl19v-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fpfpnn6qf0nlmzba81jgswjkz7s3aa5v-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z6m0hafmdj3lq42aya368n8sph2sbd07-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/fgr4i8c6aki429dak5l9gi4icb71l0am-libpciaccess-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/kl55wj6qc3v481jsgvzm5w2csnhm84zf-libSM-1.2.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g4smc26fkb43kffjr8bpddf055x7jwap-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/ppm32xjpmwr0b4khwmw0l9q41fmyl2nq-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/fcbwd075adxbr5rwgfg978pslhz6ngq1-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w9kaj51pvq7fj5311wjav6wkqaipig24-libnftnl-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/m9dqylpdc52yw6mg6sq88w6zwfs6dw87-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/20gd32zzr93v7x2cicf12bhhh84h3nya-libxshmfence-1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/in3cwyv0p2lw6kplwi619mbrc8l9rbnm-lvm2-2.03.21-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/74slss0m3yc27rifjhbmxx8qw4hms95d-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/7s1nk61vgfnfw8a1cb5f9pchf2r63izr-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qsqpkbx3lq4xmagi7h20pflpxr8sv1af-libassuan-2.5.5' from 'https://cache.nixos.org'...
copying path '/nix/store/7y7wnzsnqcznpy59xakmcslklm5viqw1-freetype-2.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rqlzd7406chf7kn5l63jwn1l7zmr20gx-libuv-1.45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3fb92f7hb90llj9dwydx6l8ds4s6v9ry-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/yqrjnp7b4s2746c3h7jh5zgac3iv2igg-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/vf0pajbs76c6y0n0426v5jfm0rs60zbd-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fnnx7y2qklglc4jvyfi61agl9sxhim6f-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/z96jh9ag5b3565lwwb5chjb9bfp5i2qv-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dyvd48ni9p15y7hvyv4za1gqgpmc902r-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7xlc4bnn6352x5m24zm712s6cka44hwr-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q4ipcwm8a9s2l04adclx7d974pqy6p6i-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/024b2716rn39gx66bb7cjrsc4smskdmy-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rc7f1r8k1c39pcj006khx15yjyf8ilv9-libxshmfence-1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bv9rpmzrpfwv04gbsnllciw525jxl1la-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/x6vs5gcfndk3wyf91kgclyywyrdnskhh-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/j7zyv8fn0g2kb4bpa9li7i7akpkp07jw-libtiff-4.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/za3yazwb4pwnrxbqcm40kcsn6v54wcmf-openssl-3.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/jki2hdv2av5x1n5mpydxx1c9xmk7j21m-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nhr9q8zhl8hkg6dziyhz5zdipqxf19f9-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/s07r6xfz17blmihln9rb4zhrd0bb6vz1-libuv-1.45.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p39gq35lgim5z21b8y7ib8zbjs0l4j5w-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/30g855n3n4llxsbhhg26zp26pxkfd636-p11-kit-0.24.1' from 'https://cache.nixos.org'...
copying path '/nix/store/119gzqcj6byxkd85wf495s7sycrvzbgi-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/qizdmm43xi65mdngal8bpbpqcdc8290d-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a8bmk817pz0qyqzbw69d9fs61ckl7bys-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/5cwzr6p1dybmaaas5s78wyry8scbnnnr-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/iavr7cwxzqyv60gshhr54zd9141jvbd5-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bpccs1i01n8l2am4q85ixddaw4iy51pq-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3q1k18v8aa6mxs538bha4ry0mp3m321l-libxcb-1.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3raimy4m1bdcnc4198ypniqwn6qbxl8z-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y5l4ajcpvja9jky9fn4781g4ngh9g6np-mesa-23.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/7zxhdamwxf5npml7dqqnzbgh53kbyla2-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lq6nx4w76nca546rxqc6jgnhm4vc54jd-libtiff-4.5.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/244hxariad3w6wr94cipqwns6mgl2610-gnupg-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gkax2qjhy3b6cvwzgbr8j0ssidg9ygnh-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jjd4z18grhky6lh8n463v648nnf5628b-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hyv940pqmdr8m9iz2s8dsyzpg1r2llh0-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/a410hs32xdxpwy3j4rsc8nqnsxbfsnnv-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/n2g3xblaz1k4civv1z6hhm1nsmp3m17p-freetype-2.13.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5kghq9393la8x9xrjn3n5x2mcs4qshr1-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/sqxzbyg0ynchibi5x8y22yj5313vmqq8-tpm2-tss-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9i2y86r8s338bs1hc2fw9c1wqqll67zk-util-linux-minimal-2.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r9kk65vf0gjp03l8abv0yzfq34mz9vad-xkeyboard-config-2.33' from 'https://cache.nixos.org'...
copying path '/nix/store/flxd58q0xazb7ybl5175yz5lhj90q0dm-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/35wbaxhhfvsqh11gsq653cmb2f6m6i00-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/p658bq1n1biz2ciz5g5g049ikp8kybln-unbound-1.17.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/z3r3zf78a94cb69s7vba4jz8cjqv7zp8-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wh8rac5jdjjf8zn838w9crh4254ic5fi-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6na552yzwml88j8g5vqf5h9ir3vw8myi-xz-5.4.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3' from 'https://cache.nixos.org'...
copying path '/nix/store/2ia8gyx95fsg07y9k2k35xlq9lvdymwz-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/d1jbygs6hcn6dysk706i9zf07yd18wmr-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hlvpr13n4zilbwfibphqgfgl1jmkhrbg-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jir0rqbcy0d9qr9kf5cwf2yphql4ykyw-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4' from 'https://cache.nixos.org'...
copying path '/nix/store/34rr5nvgljsc4bi3mxjxg8abmjr1f7hn-libtiff-4.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/692cfd3dd89y43ppbqgdfmymv7aazaq5-dbus-1.14.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7lcrbiqmwxsipc6z1rb5ggqfjp1zgsxd-python3-3.10.12-env' from 'https://cache.nixos.org'...
copying path '/nix/store/ixfgfdp4jz8cir2wwdlakx6sfhjfyy1s-libXcomposite-0.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/b2kffzcgpfk7yvfyk28f797csrl2czyq-libXfixes-6.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jyxf8cjbj3nzh00x48nfram79i63chdi-libX11-1.8.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wzqvi9myzjfpilb04nhi05l6b5j4n4g0-libXrender-0.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/5qnz1m9v47wxf9s5nrhqgx43bad7bh4f-gnutls-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3wg6vij25yl0xg5mxjbsb7w0qd65m8zf-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4s3nvyc2rv5c4gqf72nlp3k3a5bk4zzv-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p1plgin34s1kj4vh69knfykhpdnjj8bm-openssl-3.0.9-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4gpinwwdqhi927xkrfpr1hvdd56baxgk-libXrender-0.9.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pfllvzhmc2dck2418f0xg3s27mlzcyrc-libXft-2.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/29zrpf3c54d5zs1hj7bdzf97l9m2ay6h-libXcursor-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fssi1gil411dkarbdh086p03yww64lfp-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0yas1y982pxy9l4c18n7v4gznmqr7gvx-libXScrnSaver-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8n2m8r6ngqh62lay9ib7cc2vzj3vy9sm-libXdamage-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/vwvnldg7xfcmckn1qxl8b7knr1y1d46z-libxkbfile-1.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f8slkh9815gsnqcll3xkhd6m3sn1mwy7-libXfixes-6.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xgl3grkj8q02q8g8zqmsspm9dkgj080l-libXi-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/b4ycq8f1z1czksd86bwzh8kfrmpr5sxi-libXinerama-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/23k28h2cwwcz5k35qql6jf5ag1h8mc5l-curl-8.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qd14wrazwcspjv3q65vgh35pl7b8nifq-libXext-1.3.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c2049ils4wk1q7b2rwxn4gpw6kxxg2ys-libXcomposite-0.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/51grk0qrjcs7gcgjfqmc9s6wm0yjlx5b-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/rxdwv1m26wrjkh3jmvarrnw1yp4b16js-libXcursor-1.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z2f7a60y9c764mkl2prfjflvbgvkm1x6-libXinerama-1.1.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r329iys1g5v1r601aq605p1vfjhixdpc-libXtst-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jk0f1kn949w1j9mn37z3xrpwah5ar71x-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/rprpmrpqi61yx8a26iwb8fgv05bs321y-libXi-1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8' from 'https://cache.nixos.org'...
copying path '/nix/store/0k2c8vngzibhwivijc0v5rn1q33xmf5p-libXdamage-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4a2wldbmd9pmnkkv3ayn6gzl2hj2v2xh-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1nzvjrnfzmn40msycxp72zn5dvjir1h2-libXft-2.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rss1lj5wwjccqp66q0hxaw2i6h7yszb9-libXrandr-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/waw3nikdpdzhhs5q12s69sx96qgzg6ny-libXrandr-1.5.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ijp95hr3nfmnb49a3dhycj2jf6mx1dbl-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bxy745kyb1fwhpfkiaaz3wgvpkpvwcpq-dbus-1.14.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4yl0xdrgc9w6vq3igh1zghf8fsriw8hr-openssl-3.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1yrqqryd811zamfb16n3500rymlib5kg-mesa-23.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x5l03dridbdifpzkx84b5hkn9805gvqj-curl-8.1.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rwhr653pnlaw4dc106apqfmvprw2hk22-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b9lmdkxpvgkj6zc956fvhshzisqpi767-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/syjx2w4kfvnw13rgjycr2kxx3v48zpjk-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/d20qy6pzmflmz92nbi55pvp5g0nsifnz-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2fwqx6b9255230k73nds1y5bh5lpv9g5-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/6rabfa0fqjyz886q763vnpc8bb11j8h4-curl-8.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/42jx72681qzliic0xsjhvx24cil2gapk-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5' from 'https://cache.nixos.org'...
building '/nix/store/xjq7rcl53439ifjg6ybd7v68cz8xl6sa-VSCode_1.80.1_linux-x64.tar.gz.drv'...
copying path '/nix/store/l43bdmxxlkrzwic3q24ik366qyqg3s1g-nodejs-18.16.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9lxvsfg2kyydxcbbvpglmy00dl7p3lny-nss-3.79.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/7k5ycffnnkghisa76xrk7j9kgy0vhj5a-glib-2.76.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gillkja3nw8h5yxyn2g1cbcf188p5pfa-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/p7868g6sdqjx7ikmvdkdmyr392d26y8l-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3p2aqrwk6j9kzis9nz9rl88l9cndg8lw-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/iq9xfxpyn2xphkydhmk8nk773z2qxy03-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jml1qlwwqgl4n6id7s836vvrjqr5vzxi-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/rnb4c9f217ak6xwxlfqlfw0avvhclxlw-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w86k6jm7m51v813f8crvdyz688qwy91i-avahi-0.8' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.80.1/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/wxzggmv399445s13psnqh3xzni91sgd5-code-url-handler.desktop.drv'...
copying path '/nix/store/hdc4ika0mb1cv0cf6dchwxbr004rc50i-glib-2.76.3-dev' from 'https://cache.nixos.org'...
/nix/store/k2dm8y0kl76hj1q52w2m1sndv6s4bs4a-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
building '/nix/store/yjak5ykvb6v0l8rq9apbap9ypvzx19pi-code.desktop.drv'...
/nix/store/1j0g24nd96q3vbw4dv2w5fshfgi8yxph-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
100   134  100   134    0     0    376      0 --:--:-- --:--:-- --:--:--   377
copying path '/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pqj0r69mfgkd2kk3a1m95sjx891ym5a8-cups-2.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/c716v2mwsja41hmdnwwhbp2zpvw9xbg4-libnotify-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/j0kylsmynjnydadybqdhx075n1bkiah7-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/6hkdabzyqhyq5ypq4c9b2cibr1d1zg1s-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
100  129M  100  129M    0     0   135M      0 --:--:-- --:--:-- --:--:--  264M
copying path '/nix/store/zhk4yms6pqc5alpp4smcavycihbpfvy7-asar-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fpmaxm33jd66vdlf175rqrlyf33ynh7y-cups-2.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5vx779yqkxaysv48gicwlgv0ippbrhc4-systemd-253.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rsw4ri8025jgln8vpsrmg82bzgbcw3zr-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5ab5ag1k3y7gqcvkhynka6m1w3gkw36k-tracker-3.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8bm5r44msd31pwicripmwd13ib9mxav0-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/1b3r0mimglc77w3gnrxiih69i3pqfy72-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gr3i70ra2bgyv5k905n3xlibzq7m9qja-librsvg-2.55.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q0hg0951w1dv9y40m9ggln8phwil6lxc-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xv9a5r1c4qwi99gjp63ldbpi20dn3hfi-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j7a5d90sawr5qcs6rq7rm6lwd5xxv776-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ggbfzc01c3ndj274prpknfr4jm3b99s3-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/c2l2f6qf0kdazf0z55mj62p5300v3l1b-cups-2.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/db7ix62fx4nvr9j1fjdvnznl2npff4pr-librsvg-2.55.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7v1pl081h6hpi462p5vw1zrmdqyhxg53-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3mll2msvyar981irxpj29vak9n33v2gj-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/rmck308azj1rkgx888r4g1r5s8d2bsih-vscode-1.80.1.drv'...
unpacking sources
unpacking source archive /nix/store/7aiyc6k5qzxa30sqrvf01ixz4nv0lcsk-VSCode_1.80.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1689182559 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libEGL.so
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libvulkan.so.1
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libGLESv2.so
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/code
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/bin/code-tunnel
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/chrome-sandbox
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libffmpeg.so
shrinking /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/chrome_crashpad_handler
checking for references to /build/ in /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1...
patching script interpreter paths in /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash"
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/kvwa01jm1pflgikh4z8sp4pbzbwp1pbp-unzip-6.0/lib'),
          PosixPath('/nix/store/51grk0qrjcs7gcgjfqmc9s6wm0yjlx5b-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/cq6b7sg86m9ddvn4692kfh5j6rs50pl7-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/zhk4yms6pqc5alpp4smcavycihbpfvy7-asar-3.2.0/lib'),
          PosixPath('/nix/store/3mll2msvyar981irxpj29vak9n33v2gj-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/7s1nk61vgfnfw8a1cb5f9pchf2r63izr-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/ydm8jb34pxkgjvg0spxqx4xy1fb4k45a-die-hook/lib'),
          PosixPath('/nix/store/7v1pl081h6hpi462p5vw1zrmdqyhxg53-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/ggbfzc01c3ndj274prpknfr4jm3b99s3-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/bxy745kyb1fwhpfkiaaz3wgvpkpvwcpq-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/9714v7c4cgpm4yqcyqk6n9xw9iq3a1bs-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/7wdj9vrxkphv6z5jkzw6l59w98rh3knn-expat-2.5.0/lib'),
          PosixPath('/nix/store/692cfd3dd89y43ppbqgdfmymv7aazaq5-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/lib'),
          PosixPath('/nix/store/hdc4ika0mb1cv0cf6dchwxbr004rc50i-glib-2.76.3-dev/lib'),
          PosixPath('/nix/store/b3axl73v3yvqqx7g47njqb5wzxvm280p-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib'),
          PosixPath('/nix/store/wxyh848a6xcqy2v8727vcwspri53pqwi-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/g8l012l0q2xbl27da8zipg39mnpf40gb-libffi-3.4.4/lib'),
          PosixPath('/nix/store/c33y3c1b56my7vkainrbdms7glv5g8qf-gettext-0.21.1/lib'),
          PosixPath('/nix/store/qzkn2w601h2plgbgf311l648avhgxr9q-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/7k5ycffnnkghisa76xrk7j9kgy0vhj5a-glib-2.76.3-bin/lib'),
          PosixPath('/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib'),
          PosixPath('/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/rsw4ri8025jgln8vpsrmg82bzgbcw3zr-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/jir0rqbcy0d9qr9kf5cwf2yphql4ykyw-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/n2g3xblaz1k4civv1z6hhm1nsmp3m17p-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/isbmyzm2shmp0wsjr4cy45v2i58h2zvw-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/118gd5v4dr5zsmqkd4bigp3j5vhmdmn5-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/5n8qi0pk2k60wf8khdimdxl31bn528nm-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/bl2qwy78jr2sqm260imgxmd5dzhjqvag-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/4c0gqclx7ak3hjl5g7vyn3rd4d8mhwsq-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/1xmy3n2z9ravczfcr3kxx7f2f4wi41a7-brotli-1.0.9/lib'),
          PosixPath('/nix/store/z96jh9ag5b3565lwwb5chjb9bfp5i2qv-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/m9dqylpdc52yw6mg6sq88w6zwfs6dw87-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/7y7wnzsnqcznpy59xakmcslklm5viqw1-freetype-2.13.0/lib'),
          PosixPath('/nix/store/2ia8gyx95fsg07y9k2k35xlq9lvdymwz-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/jjd4z18grhky6lh8n463v648nnf5628b-pixman-0.42.2/lib'),
          PosixPath('/nix/store/qd14wrazwcspjv3q65vgh35pl7b8nifq-libXext-1.3.4-dev/lib'),
          PosixPath('/nix/store/zk9v0nr5zdfi1ybkhcfifmxsng7hfl23-xorgproto-2021.5/lib'),
          PosixPath('/nix/store/gj8i21xx87ip9b971j2d1m0rmrzyhbir-libXau-1.0.9-dev/lib'),
          PosixPath('/nix/store/sd7f8jc360w6wbgnrbi0vk6wfjzhbgbi-libXau-1.0.9/lib'),
          PosixPath('/nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4/lib'),
          PosixPath('/nix/store/4gpinwwdqhi927xkrfpr1hvdd56baxgk-libXrender-0.9.10-dev/lib'),
          PosixPath('/nix/store/jyxf8cjbj3nzh00x48nfram79i63chdi-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/3q1k18v8aa6mxs538bha4ry0mp3m321l-libxcb-1.14-dev/lib'),
          PosixPath('/nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14/lib'),
          PosixPath('/nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib'),
          PosixPath('/nix/store/wzqvi9myzjfpilb04nhi05l6b5j4n4g0-libXrender-0.9.10/lib'),
          PosixPath('/nix/store/d1jbygs6hcn6dysk706i9zf07yd18wmr-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/flxd58q0xazb7ybl5175yz5lhj90q0dm-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/42jx72681qzliic0xsjhvx24cil2gapk-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/rwhr653pnlaw4dc106apqfmvprw2hk22-libGL-1.6.0/lib'),
          PosixPath('/nix/store/4a2wldbmd9pmnkkv3ayn6gzl2hj2v2xh-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/b9lmdkxpvgkj6zc956fvhshzisqpi767-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib'),
          PosixPath('/nix/store/nvnwn29jwmjax1idqmrabr724dg4wr8m-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/v782rrhxbvfjih3j3syxdsdb9ka4wgvf-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/q0hg0951w1dv9y40m9ggln8phwil6lxc-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/34rr5nvgljsc4bi3mxjxg8abmjr1f7hn-libtiff-4.5.0-dev/lib'),
          PosixPath('/nix/store/zwkr4kjcjs213pw9mhzi46bzlw6qwxzq-libdeflate-1.18/lib'),
          PosixPath('/nix/store/qizdmm43xi65mdngal8bpbpqcdc8290d-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/q4ipcwm8a9s2l04adclx7d974pqy6p6i-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/yxgca61a6rwhdhpbh966r8v0hzvfsyzj-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/6na552yzwml88j8g5vqf5h9ir3vw8myi-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/j9mafmdr7vmbvwznmd8axg7vgqn93m11-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/zg4pmlz71whz5vc1ald36r1fgjsasl7x-xz-5.4.3/lib'),
          PosixPath('/nix/store/lq6nx4w76nca546rxqc6jgnhm4vc54jd-libtiff-4.5.0-bin/lib'),
          PosixPath('/nix/store/j7zyv8fn0g2kb4bpa9li7i7akpkp07jw-libtiff-4.5.0/lib'),
          PosixPath('/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/s2bxq8qkwaw0jri2chpk96rwig1ckwbj-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/s3f67kvsn55rxp2rc98xv0hkq364yci1-libICE-1.0.10-dev/lib'),
          PosixPath('/nix/store/qckyrf6wkm051x2n66nlr17kpvdg1j7a-libICE-1.0.10/lib'),
          PosixPath('/nix/store/kl55wj6qc3v481jsgvzm5w2csnhm84zf-libSM-1.2.3-dev/lib'),
          PosixPath('/nix/store/z75hj377vqc025q2qyyaaxzc6cbqa6nh-libSM-1.2.3/lib'),
          PosixPath('/nix/store/c2049ils4wk1q7b2rwxn4gpw6kxxg2ys-libXcomposite-0.4.5-dev/lib'),
          PosixPath('/nix/store/f8slkh9815gsnqcll3xkhd6m3sn1mwy7-libXfixes-6.0.0-dev/lib'),
          PosixPath('/nix/store/b2kffzcgpfk7yvfyk28f797csrl2czyq-libXfixes-6.0.0/lib'),
          PosixPath('/nix/store/ixfgfdp4jz8cir2wwdlakx6sfhjfyy1s-libXcomposite-0.4.5/lib'),
          PosixPath('/nix/store/rxdwv1m26wrjkh3jmvarrnw1yp4b16js-libXcursor-1.2.0-dev/lib'),
          PosixPath('/nix/store/29zrpf3c54d5zs1hj7bdzf97l9m2ay6h-libXcursor-1.2.0/lib'),
          PosixPath('/nix/store/0k2c8vngzibhwivijc0v5rn1q33xmf5p-libXdamage-1.1.5-dev/lib'),
          PosixPath('/nix/store/8n2m8r6ngqh62lay9ib7cc2vzj3vy9sm-libXdamage-1.1.5/lib'),
          PosixPath('/nix/store/rprpmrpqi61yx8a26iwb8fgv05bs321y-libXi-1.8-dev/lib'),
          PosixPath('/nix/store/xgl3grkj8q02q8g8zqmsspm9dkgj080l-libXi-1.8/lib'),
          PosixPath('/nix/store/waw3nikdpdzhhs5q12s69sx96qgzg6ny-libXrandr-1.5.2-dev/lib'),
          PosixPath('/nix/store/rss1lj5wwjccqp66q0hxaw2i6h7yszb9-libXrandr-1.5.2/lib'),
          PosixPath('/nix/store/j7a5d90sawr5qcs6rq7rm6lwd5xxv776-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/6hkdabzyqhyq5ypq4c9b2cibr1d1zg1s-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/hyns944pqgblw4icskylvlpm5krmfvcr-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/plhx8b1y0sz1g1rwh269iassscs2iqxn-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/1nzvjrnfzmn40msycxp72zn5dvjir1h2-libXft-2.3.6-dev/lib'),
          PosixPath('/nix/store/pfllvzhmc2dck2418f0xg3s27mlzcyrc-libXft-2.3.6/lib'),
          PosixPath('/nix/store/8bm5r44msd31pwicripmwd13ib9mxav0-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib'),
          PosixPath('/nix/store/hlvpr13n4zilbwfibphqgfgl1jmkhrbg-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/z3r3zf78a94cb69s7vba4jz8cjqv7zp8-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib'),
          PosixPath('/nix/store/n1bzn860c28krlpaa29xbnp1ngvncnp0-wayland-protocols-1.31/lib'),
          PosixPath('/nix/store/z2f7a60y9c764mkl2prfjflvbgvkm1x6-libXinerama-1.1.4-dev/lib'),
          PosixPath('/nix/store/b4ycq8f1z1czksd86bwzh8kfrmpr5sxi-libXinerama-1.1.4/lib'),
          PosixPath('/nix/store/c2l2f6qf0kdazf0z55mj62p5300v3l1b-cups-2.4.5-dev/lib'),
          PosixPath('/nix/store/dy8p07vrrhdgpnl45xz9c0k0didbikdh-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/c6v3ix7r8gy6fgq1jssswkdk4xnk8fwk-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/pqj0r69mfgkd2kk3a1m95sjx891ym5a8-cups-2.4.5-lib/lib'),
          PosixPath('/nix/store/fpmaxm33jd66vdlf175rqrlyf33ynh7y-cups-2.4.5/lib'),
          PosixPath('/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/db7ix62fx4nvr9j1fjdvnznl2npff4pr-librsvg-2.55.1-dev/lib'),
          PosixPath('/nix/store/gr3i70ra2bgyv5k905n3xlibzq7m9qja-librsvg-2.55.1/lib'),
          PosixPath('/nix/store/sprx92b3v49if4m7wi7iahclfsi4nwvn-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/r4yhq8354lsxzqpkk8ryqgvsd1zzilc9-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/bxsly8a56yb8kyrq03s82a3vyc8fqrb3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/nf1lkdrhapsx5lr6diyxyjr7pb7r20gr-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/a9ndjg0b1ivi0av9m93vfkrndp7fqbw1-strip.sh/lib'),
          PosixPath('/nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/3n3qgli8lzyp7ks3798h8dlbysngjwqv-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/rnb4c9f217ak6xwxlfqlfw0avvhclxlw-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/1b3r0mimglc77w3gnrxiih69i3pqfy72-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/0yas1y982pxy9l4c18n7v4gznmqr7gvx-libXScrnSaver-1.2.3/lib'),
          PosixPath('/nix/store/rc7f1r8k1c39pcj006khx15yjyf8ilv9-libxshmfence-1.3-dev/lib'),
          PosixPath('/nix/store/20gd32zzr93v7x2cicf12bhhh84h3nya-libxshmfence-1.3/lib'),
          PosixPath('/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/lib'),
          PosixPath('/nix/store/v286z87irid5vn13y2z6fphfrzmgj0kf-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/vf0pajbs76c6y0n0426v5jfm0rs60zbd-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/01dw7p6dm166qxydpvzl9609b4kd4bl4-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/1cmgydaldy7zralnriy75iq0ygv0c70d-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/k722plplq279zslc0s7nibk3kc7jdldg-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/3raimy4m1bdcnc4198ypniqwn6qbxl8z-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/x6vs5gcfndk3wyf91kgclyywyrdnskhh-nspr-4.35/lib'),
          PosixPath('/nix/store/9lxvsfg2kyydxcbbvpglmy00dl7p3lny-nss-3.79.4-dev/lib'),
          PosixPath('/nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4/lib'),
          PosixPath('/nix/store/r329iys1g5v1r601aq605p1vfjhixdpc-libXtst-1.2.3/lib'),
          PosixPath('/nix/store/vwvnldg7xfcmckn1qxl8b7knr1y1d46z-libxkbfile-1.1.0-dev/lib'),
          PosixPath('/nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0/lib'),
          PosixPath('/nix/store/p691jsa2ilmqx4q0lfzhb74dkpzmfary-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/wxsp2rzmvn9vjsymm9zfbdn8r9brssd9-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/8i2m3yvrfrf4c5yv8is2akgyb09p9kgf-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/jq5phghfa28brwd4bmxvfcqq30319pzl-attr-2.5.1/lib'),
          PosixPath('/nix/store/1n19h2v246ahp9rksw0y7q87c58rjax5-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/70j4l1308cm010b2xkmyzfihxn0nng19-libcap-2.69/lib'),
          PosixPath('/nix/store/5vx779yqkxaysv48gicwlgv0ippbrhc4-systemd-253.5-dev/lib'),
          PosixPath('/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib'),
          PosixPath('/nix/store/xv9a5r1c4qwi99gjp63ldbpi20dn3hfi-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/c716v2mwsja41hmdnwwhbp2zpvw9xbg4-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/9i2y86r8s338bs1hc2fw9c1wqqll67zk-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/y29av0yrddszvm2y01yx34q8fzm7w2n5-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/gz4xqy346zrbgvsf2b36pxcgilxd2inc-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/gkax2qjhy3b6cvwzgbr8j0ssidg9ygnh-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/5cwzr6p1dybmaaas5s78wyry8scbnnnr-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/3fb92f7hb90llj9dwydx6l8ds4s6v9ry-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/1yrqqryd811zamfb16n3500rymlib5kg-mesa-23.1.3-dev/lib'),
          PosixPath('/nix/store/ijp95hr3nfmnb49a3dhycj2jf6mx1dbl-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/jk0f1kn949w1j9mn37z3xrpwah5ar71x-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/y5l4ajcpvja9jky9fn4781g4ngh9g6np-mesa-23.1.3/lib'),
          PosixPath('/nix/store/kvwa01jm1pflgikh4z8sp4pbzbwp1pbp-unzip-6.0/lib'),
          PosixPath('/nix/store/51grk0qrjcs7gcgjfqmc9s6wm0yjlx5b-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/cq6b7sg86m9ddvn4692kfh5j6rs50pl7-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/zhk4yms6pqc5alpp4smcavycihbpfvy7-asar-3.2.0/lib'),
          PosixPath('/nix/store/3mll2msvyar981irxpj29vak9n33v2gj-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/7s1nk61vgfnfw8a1cb5f9pchf2r63izr-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/ydm8jb34pxkgjvg0spxqx4xy1fb4k45a-die-hook/lib'),
          PosixPath('/nix/store/7v1pl081h6hpi462p5vw1zrmdqyhxg53-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/ggbfzc01c3ndj274prpknfr4jm3b99s3-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/bxy745kyb1fwhpfkiaaz3wgvpkpvwcpq-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/9714v7c4cgpm4yqcyqk6n9xw9iq3a1bs-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/7wdj9vrxkphv6z5jkzw6l59w98rh3knn-expat-2.5.0/lib'),
          PosixPath('/nix/store/692cfd3dd89y43ppbqgdfmymv7aazaq5-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/lib'),
          PosixPath('/nix/store/hdc4ika0mb1cv0cf6dchwxbr004rc50i-glib-2.76.3-dev/lib'),
          PosixPath('/nix/store/b3axl73v3yvqqx7g47njqb5wzxvm280p-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib'),
          PosixPath('/nix/store/wxyh848a6xcqy2v8727vcwspri53pqwi-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/g8l012l0q2xbl27da8zipg39mnpf40gb-libffi-3.4.4/lib'),
          PosixPath('/nix/store/c33y3c1b56my7vkainrbdms7glv5g8qf-gettext-0.21.1/lib'),
          PosixPath('/nix/store/qzkn2w601h2plgbgf311l648avhgxr9q-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/7k5ycffnnkghisa76xrk7j9kgy0vhj5a-glib-2.76.3-bin/lib'),
          PosixPath('/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib'),
          PosixPath('/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/rsw4ri8025jgln8vpsrmg82bzgbcw3zr-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/jir0rqbcy0d9qr9kf5cwf2yphql4ykyw-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/n2g3xblaz1k4civv1z6hhm1nsmp3m17p-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/isbmyzm2shmp0wsjr4cy45v2i58h2zvw-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/118gd5v4dr5zsmqkd4bigp3j5vhmdmn5-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/5n8qi0pk2k60wf8khdimdxl31bn528nm-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/bl2qwy78jr2sqm260imgxmd5dzhjqvag-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/4c0gqclx7ak3hjl5g7vyn3rd4d8mhwsq-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/1xmy3n2z9ravczfcr3kxx7f2f4wi41a7-brotli-1.0.9/lib'),
          PosixPath('/nix/store/z96jh9ag5b3565lwwb5chjb9bfp5i2qv-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/m9dqylpdc52yw6mg6sq88w6zwfs6dw87-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/7y7wnzsnqcznpy59xakmcslklm5viqw1-freetype-2.13.0/lib'),
          PosixPath('/nix/store/2ia8gyx95fsg07y9k2k35xlq9lvdymwz-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/jjd4z18grhky6lh8n463v648nnf5628b-pixman-0.42.2/lib'),
          PosixPath('/nix/store/qd14wrazwcspjv3q65vgh35pl7b8nifq-libXext-1.3.4-dev/lib'),
          PosixPath('/nix/store/zk9v0nr5zdfi1ybkhcfifmxsng7hfl23-xorgproto-2021.5/lib'),
          PosixPath('/nix/store/gj8i21xx87ip9b971j2d1m0rmrzyhbir-libXau-1.0.9-dev/lib'),
          PosixPath('/nix/store/sd7f8jc360w6wbgnrbi0vk6wfjzhbgbi-libXau-1.0.9/lib'),
          PosixPath('/nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4/lib'),
          PosixPath('/nix/store/4gpinwwdqhi927xkrfpr1hvdd56baxgk-libXrender-0.9.10-dev/lib'),
          PosixPath('/nix/store/jyxf8cjbj3nzh00x48nfram79i63chdi-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/3q1k18v8aa6mxs538bha4ry0mp3m321l-libxcb-1.14-dev/lib'),
          PosixPath('/nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14/lib'),
          PosixPath('/nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib'),
          PosixPath('/nix/store/wzqvi9myzjfpilb04nhi05l6b5j4n4g0-libXrender-0.9.10/lib'),
          PosixPath('/nix/store/d1jbygs6hcn6dysk706i9zf07yd18wmr-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/flxd58q0xazb7ybl5175yz5lhj90q0dm-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/42jx72681qzliic0xsjhvx24cil2gapk-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/rwhr653pnlaw4dc106apqfmvprw2hk22-libGL-1.6.0/lib'),
          PosixPath('/nix/store/4a2wldbmd9pmnkkv3ayn6gzl2hj2v2xh-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/b9lmdkxpvgkj6zc956fvhshzisqpi767-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib'),
          PosixPath('/nix/store/nvnwn29jwmjax1idqmrabr724dg4wr8m-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/v782rrhxbvfjih3j3syxdsdb9ka4wgvf-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/q0hg0951w1dv9y40m9ggln8phwil6lxc-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/34rr5nvgljsc4bi3mxjxg8abmjr1f7hn-libtiff-4.5.0-dev/lib'),
          PosixPath('/nix/store/zwkr4kjcjs213pw9mhzi46bzlw6qwxzq-libdeflate-1.18/lib'),
          PosixPath('/nix/store/qizdmm43xi65mdngal8bpbpqcdc8290d-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/q4ipcwm8a9s2l04adclx7d974pqy6p6i-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/yxgca61a6rwhdhpbh966r8v0hzvfsyzj-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/6na552yzwml88j8g5vqf5h9ir3vw8myi-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/j9mafmdr7vmbvwznmd8axg7vgqn93m11-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/zg4pmlz71whz5vc1ald36r1fgjsasl7x-xz-5.4.3/lib'),
          PosixPath('/nix/store/lq6nx4w76nca546rxqc6jgnhm4vc54jd-libtiff-4.5.0-bin/lib'),
          PosixPath('/nix/store/j7zyv8fn0g2kb4bpa9li7i7akpkp07jw-libtiff-4.5.0/lib'),
          PosixPath('/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/s2bxq8qkwaw0jri2chpk96rwig1ckwbj-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/s3f67kvsn55rxp2rc98xv0hkq364yci1-libICE-1.0.10-dev/lib'),
          PosixPath('/nix/store/qckyrf6wkm051x2n66nlr17kpvdg1j7a-libICE-1.0.10/lib'),
          PosixPath('/nix/store/kl55wj6qc3v481jsgvzm5w2csnhm84zf-libSM-1.2.3-dev/lib'),
          PosixPath('/nix/store/z75hj377vqc025q2qyyaaxzc6cbqa6nh-libSM-1.2.3/lib'),
          PosixPath('/nix/store/c2049ils4wk1q7b2rwxn4gpw6kxxg2ys-libXcomposite-0.4.5-dev/lib'),
          PosixPath('/nix/store/f8slkh9815gsnqcll3xkhd6m3sn1mwy7-libXfixes-6.0.0-dev/lib'),
          PosixPath('/nix/store/b2kffzcgpfk7yvfyk28f797csrl2czyq-libXfixes-6.0.0/lib'),
          PosixPath('/nix/store/ixfgfdp4jz8cir2wwdlakx6sfhjfyy1s-libXcomposite-0.4.5/lib'),
          PosixPath('/nix/store/rxdwv1m26wrjkh3jmvarrnw1yp4b16js-libXcursor-1.2.0-dev/lib'),
          PosixPath('/nix/store/29zrpf3c54d5zs1hj7bdzf97l9m2ay6h-libXcursor-1.2.0/lib'),
          PosixPath('/nix/store/0k2c8vngzibhwivijc0v5rn1q33xmf5p-libXdamage-1.1.5-dev/lib'),
          PosixPath('/nix/store/8n2m8r6ngqh62lay9ib7cc2vzj3vy9sm-libXdamage-1.1.5/lib'),
          PosixPath('/nix/store/rprpmrpqi61yx8a26iwb8fgv05bs321y-libXi-1.8-dev/lib'),
          PosixPath('/nix/store/xgl3grkj8q02q8g8zqmsspm9dkgj080l-libXi-1.8/lib'),
          PosixPath('/nix/store/waw3nikdpdzhhs5q12s69sx96qgzg6ny-libXrandr-1.5.2-dev/lib'),
          PosixPath('/nix/store/rss1lj5wwjccqp66q0hxaw2i6h7yszb9-libXrandr-1.5.2/lib'),
          PosixPath('/nix/store/j7a5d90sawr5qcs6rq7rm6lwd5xxv776-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/6hkdabzyqhyq5ypq4c9b2cibr1d1zg1s-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/hyns944pqgblw4icskylvlpm5krmfvcr-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/plhx8b1y0sz1g1rwh269iassscs2iqxn-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/1nzvjrnfzmn40msycxp72zn5dvjir1h2-libXft-2.3.6-dev/lib'),
          PosixPath('/nix/store/pfllvzhmc2dck2418f0xg3s27mlzcyrc-libXft-2.3.6/lib'),
          PosixPath('/nix/store/8bm5r44msd31pwicripmwd13ib9mxav0-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib'),
          PosixPath('/nix/store/hlvpr13n4zilbwfibphqgfgl1jmkhrbg-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/z3r3zf78a94cb69s7vba4jz8cjqv7zp8-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib'),
          PosixPath('/nix/store/n1bzn860c28krlpaa29xbnp1ngvncnp0-wayland-protocols-1.31/lib'),
          PosixPath('/nix/store/z2f7a60y9c764mkl2prfjflvbgvkm1x6-libXinerama-1.1.4-dev/lib'),
          PosixPath('/nix/store/b4ycq8f1z1czksd86bwzh8kfrmpr5sxi-libXinerama-1.1.4/lib'),
          PosixPath('/nix/store/c2l2f6qf0kdazf0z55mj62p5300v3l1b-cups-2.4.5-dev/lib'),
          PosixPath('/nix/store/dy8p07vrrhdgpnl45xz9c0k0didbikdh-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/c6v3ix7r8gy6fgq1jssswkdk4xnk8fwk-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/pqj0r69mfgkd2kk3a1m95sjx891ym5a8-cups-2.4.5-lib/lib'),
          PosixPath('/nix/store/fpmaxm33jd66vdlf175rqrlyf33ynh7y-cups-2.4.5/lib'),
          PosixPath('/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/db7ix62fx4nvr9j1fjdvnznl2npff4pr-librsvg-2.55.1-dev/lib'),
          PosixPath('/nix/store/gr3i70ra2bgyv5k905n3xlibzq7m9qja-librsvg-2.55.1/lib'),
          PosixPath('/nix/store/sprx92b3v49if4m7wi7iahclfsi4nwvn-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/r4yhq8354lsxzqpkk8ryqgvsd1zzilc9-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/bxsly8a56yb8kyrq03s82a3vyc8fqrb3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/nf1lkdrhapsx5lr6diyxyjr7pb7r20gr-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/a9ndjg0b1ivi0av9m93vfkrndp7fqbw1-strip.sh/lib'),
          PosixPath('/nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/3n3qgli8lzyp7ks3798h8dlbysngjwqv-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/rnb4c9f217ak6xwxlfqlfw0avvhclxlw-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/1b3r0mimglc77w3gnrxiih69i3pqfy72-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/0yas1y982pxy9l4c18n7v4gznmqr7gvx-libXScrnSaver-1.2.3/lib'),
          PosixPath('/nix/store/rc7f1r8k1c39pcj006khx15yjyf8ilv9-libxshmfence-1.3-dev/lib'),
          PosixPath('/nix/store/20gd32zzr93v7x2cicf12bhhh84h3nya-libxshmfence-1.3/lib'),
          PosixPath('/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/lib'),
          PosixPath('/nix/store/v286z87irid5vn13y2z6fphfrzmgj0kf-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/vf0pajbs76c6y0n0426v5jfm0rs60zbd-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/01dw7p6dm166qxydpvzl9609b4kd4bl4-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/1cmgydaldy7zralnriy75iq0ygv0c70d-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/k722plplq279zslc0s7nibk3kc7jdldg-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/3raimy4m1bdcnc4198ypniqwn6qbxl8z-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/x6vs5gcfndk3wyf91kgclyywyrdnskhh-nspr-4.35/lib'),
          PosixPath('/nix/store/9lxvsfg2kyydxcbbvpglmy00dl7p3lny-nss-3.79.4-dev/lib'),
          PosixPath('/nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4/lib'),
          PosixPath('/nix/store/r329iys1g5v1r601aq605p1vfjhixdpc-libXtst-1.2.3/lib'),
          PosixPath('/nix/store/vwvnldg7xfcmckn1qxl8b7knr1y1d46z-libxkbfile-1.1.0-dev/lib'),
          PosixPath('/nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0/lib'),
          PosixPath('/nix/store/p691jsa2ilmqx4q0lfzhb74dkpzmfary-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/wxsp2rzmvn9vjsymm9zfbdn8r9brssd9-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/8i2m3yvrfrf4c5yv8is2akgyb09p9kgf-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/jq5phghfa28brwd4bmxvfcqq30319pzl-attr-2.5.1/lib'),
          PosixPath('/nix/store/1n19h2v246ahp9rksw0y7q87c58rjax5-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/70j4l1308cm010b2xkmyzfihxn0nng19-libcap-2.69/lib'),
          PosixPath('/nix/store/5vx779yqkxaysv48gicwlgv0ippbrhc4-systemd-253.5-dev/lib'),
          PosixPath('/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib'),
          PosixPath('/nix/store/xv9a5r1c4qwi99gjp63ldbpi20dn3hfi-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/c716v2mwsja41hmdnwwhbp2zpvw9xbg4-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/9i2y86r8s338bs1hc2fw9c1wqqll67zk-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/y29av0yrddszvm2y01yx34q8fzm7w2n5-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/gz4xqy346zrbgvsf2b36pxcgilxd2inc-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/gkax2qjhy3b6cvwzgbr8j0ssidg9ygnh-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/5cwzr6p1dybmaaas5s78wyry8scbnnnr-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/3fb92f7hb90llj9dwydx6l8ds4s6v9ry-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/1yrqqryd811zamfb16n3500rymlib5kg-mesa-23.1.3-dev/lib'),
          PosixPath('/nix/store/ijp95hr3nfmnb49a3dhycj2jf6mx1dbl-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/jk0f1kn949w1j9mn37z3xrpwah5ar71x-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/y5l4ajcpvja9jky9fn4781g4ngh9g6np-mesa-23.1.3/lib')],
 'paths': [PosixPath('/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib'),
                          PosixPath('/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib')]}
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib
    libXext.so.6 -> found: /nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4/lib
    libxcb.so.1 -> found: /nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib:/nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4/lib:/nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/code
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/code
    libffmpeg.so -> found: /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libglib-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgio-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libnss3.so -> found: /nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4/lib
    libnssutil3.so -> found: /nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4/lib
    libsmime3.so -> found: /nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4/lib
    libnspr4.so -> found: /nix/store/x6vs5gcfndk3wyf91kgclyywyrdnskhh-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/692cfd3dd89y43ppbqgdfmymv7aazaq5-dbus-1.14.8-lib/lib
    libdrm.so.2 -> found: /nix/store/3fb92f7hb90llj9dwydx6l8ds4s6v9ry-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib
    libXcomposite.so.1 -> found: /nix/store/ixfgfdp4jz8cir2wwdlakx6sfhjfyy1s-libXcomposite-0.4.5/lib
    libXdamage.so.1 -> found: /nix/store/8n2m8r6ngqh62lay9ib7cc2vzj3vy9sm-libXdamage-1.1.5/lib
    libXext.so.6 -> found: /nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4/lib
    libXfixes.so.3 -> found: /nix/store/b2kffzcgpfk7yvfyk28f797csrl2czyq-libXfixes-6.0.0/lib
    libXrandr.so.2 -> found: /nix/store/rss1lj5wwjccqp66q0hxaw2i6h7yszb9-libXrandr-1.5.2/lib
    libgbm.so.1 -> found: /nix/store/y5l4ajcpvja9jky9fn4781g4ngh9g6np-mesa-23.1.3/lib
    libexpat.so.1 -> found: /nix/store/7wdj9vrxkphv6z5jkzw6l59w98rh3knn-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14/lib
    libxkbcommon.so.0 -> found: /nix/store/fssi1gil411dkarbdh086p03yww64lfp-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/k722plplq279zslc0s7nibk3kc7jdldg-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib:/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib:/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib:/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib:/nix/store/p6c104w31k8b5qvmf4asvngpr978r0gr-nss-3.79.4/lib:/nix/store/x6vs5gcfndk3wyf91kgclyywyrdnskhh-nspr-4.35/lib:/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib:/nix/store/692cfd3dd89y43ppbqgdfmymv7aazaq5-dbus-1.14.8-lib/lib:/nix/store/3fb92f7hb90llj9dwydx6l8ds4s6v9ry-libdrm-2.4.115/lib:/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib:/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib:/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib:/nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib:/nix/store/ixfgfdp4jz8cir2wwdlakx6sfhjfyy1s-libXcomposite-0.4.5/lib:/nix/store/8n2m8r6ngqh62lay9ib7cc2vzj3vy9sm-libXdamage-1.1.5/lib:/nix/store/vmcs77byzpaghzvr403z2c3546wgh1f0-libXext-1.3.4/lib:/nix/store/b2kffzcgpfk7yvfyk28f797csrl2czyq-libXfixes-6.0.0/lib:/nix/store/rss1lj5wwjccqp66q0hxaw2i6h7yszb9-libXrandr-1.5.2/lib:/nix/store/y5l4ajcpvja9jky9fn4781g4ngh9g6np-mesa-23.1.3/lib:/nix/store/7wdj9vrxkphv6z5jkzw6l59w98rh3knn-expat-2.5.0/lib:/nix/store/a7ypkzyd8fpk58w193ifkybdznvfjcmj-libxcb-1.14/lib:/nix/store/fssi1gil411dkarbdh086p03yww64lfp-libxkbcommon-1.5.0/lib:/nix/store/k722plplq279zslc0s7nibk3kc7jdldg-alsa-lib-1.2.9/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib:/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib:/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib:/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib:/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgobject-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libglib-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgobject-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libglib-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib:/nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/v286z87irid5vn13y2z6fphfrzmgj0kf-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib:/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib:/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib:/nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib:/nix/store/v286z87irid5vn13y2z6fphfrzmgj0kf-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgobject-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libglib-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgobject-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libglib-2.0.so.0 -> found: /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib:/nix/store/dvmgps41f3f14jv5b487d9zdbxlb2mik-libxkbfile-1.1.0/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/v286z87irid5vn13y2z6fphfrzmgj0kf-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib:/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib:/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib:/nix/store/wmi7ifah7ggl9bah85zpmsgxv6lk04a7-zlib-1.2.13/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib:/nix/store/v286z87irid5vn13y2z6fphfrzmgj0kf-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/lib:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/lib:/nix/store/g9k5bwndk4rjnwjx6sj40nx96xa8a0fh-libdbusmenu-glib-16.04.0/lib:/nix/store/3ycvv2k8j2nj4ia3rnlf47fdc5cyg5n4-wayland-1.22.0/lib:/nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/b0b54k59335pb3ljizwxc7zq89j3sanc-vscode-1.80.1
```
