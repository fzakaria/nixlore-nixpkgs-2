From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.80.1 -> 1.80.2
Date: Fri, 28 Jul 2023 00:29:02 +0000
Message-ID: <245801.c1654797914@nixpkgs.nixlore.dev>
In-Reply-To: <245801@nixpkgs.nixlore.dev>
References: <245801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245801#issuecomment-1654797914
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/53ny8mashjm2y828mg4qpmghwk8fnxc9-code.desktop.drv
  /nix/store/9zwxliy41lg6mmj4fp257v01vfwa4yv3-VSCode_1.80.2_linux-x64.tar.gz.drv
  /nix/store/b9717pg9v3chxb1h8d4k8jisf6awh88i-code-url-handler.desktop.drv
  /nix/store/6329w0q8sjh1i96qb2jsl5qlc0y8ngcx-vscode-1.80.2.drv
these 225 paths will be fetched (83.50 MiB download, 430.03 MiB unpacked):
  /nix/store/f4wz513bhxc3gb0qx8284hls3m211qaq-alsa-lib-1.2.9
  /nix/store/4gb8dw99hmz1n84ribm5ra4lzbvyw45z-alsa-lib-1.2.9-dev
  /nix/store/ml8b8xg266nkp55cib9wxr01lzfwsrid-alsa-topology-conf-1.2.5.1
  /nix/store/c3dkhyvz80kimcvhkjypz4w08wbygr0g-alsa-ucm-conf-1.2.9
  /nix/store/6kvrjbhmhnzcrxlsxc0dm0zazsm946f2-asar-3.2.0
  /nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3
  /nix/store/kry0a309dr7jm1y9vpkggl0pxpd1a2sc-at-spi2-core-2.48.3-dev
  /nix/store/z2sp5fpkzd65knb9ak45bl2q7cqfp4m2-attr-2.5.1-bin
  /nix/store/lx9246pvhv6snsqp7h348d8273fx26fh-attr-2.5.1-dev
  /nix/store/r6z7mrq1hbim0hafwk3gwm98x039s26v-audit-3.1.1
  /nix/store/s4a3cb4w53pi92ciiwzf61nq2rmr8c1s-auto-patchelf-hook
  /nix/store/xvlkwxa5xwq6rbfs55sq0s9d543qkxaa-avahi-0.8
  /nix/store/0kp5iizg5gnxm3flx8q74w0kbalad1x8-binutils-wrapper-2.40
  /nix/store/0h9vgjbmpq8akq3iika3jhah1wln4l0p-bzip2-1.0.8-dev
  /nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0
  /nix/store/sfw83wf115jb435rbqql9apmvd2l4y2i-cairo-1.16.0-dev
  /nix/store/7i5wh1691f5zxcf1md3wdzyvn9m0fd71-cryptsetup-2.6.1
  /nix/store/8hdcnp0qk9kkb429ygxh6fklc6j9xg2a-cups-2.4.6
  /nix/store/82p8xgcrb9qn01rabzh6a200yvh4kqhk-cups-2.4.6-dev
  /nix/store/1lyz93i3n2hp9whal1pfspka314525f9-cups-2.4.6-lib
  /nix/store/3whscbxw9z4mk95z5dn3075z7nlpvdl6-curl-8.1.2
  /nix/store/z4jx7azf3nf85m9f9w7c1ig404r8nakp-curl-8.1.2-bin
  /nix/store/0b9yjr4ddbwwn6x5rmwqrx53ajpvrk79-curl-8.1.2-dev
  /nix/store/79zy6pgvbxzc593hyhzxd00kk8y0v6c1-curl-8.1.2-man
  /nix/store/986ma3psb6h0664xkpavm74yrzm8np64-db-4.8.30
  /nix/store/4dvigfdx8qyvl4vkw9qic2hnmln75ic5-dbus-1.14.8
  /nix/store/dlj6ph90bmlqi3wl9snw8jn9072hrhh7-dbus-1.14.8-dev
  /nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib
  /nix/store/hg0iba5aid4m3av3pqhj3xf93hza4d7g-dconf-0.40.0-lib
  /nix/store/0xy4cjq37igycw2aldpi8k09ljkrx4v2-dejavu-fonts-minimal-2.37
  /nix/store/7kyb9i6jnd5jyxx04wh9y1zzmbphdf1l-desktop-file-utils-0.26
  /nix/store/5gvpk01q55l5fln3zxblgfj8kkh6ghp6-die-hook
  /nix/store/s6gqikjb9cv6ybkax8spfdva4p02pzyl-dns-root-data-2019-01-11
  /nix/store/qxdwsjjlah6f36nvd1rfdaxafjp446zc-elfutils-0.189
  /nix/store/yl01rd58vp4m8bbhkihpk132cprfmx6f-expand-response-params
  /nix/store/pl74gzzdjagqybwg4srwgvg233rxg12d-expat-2.5.0-dev
  /nix/store/cfi1n1k506i1cizg6mxf6bbi99lqxac9-fontconfig-2.14.2
  /nix/store/sjmf7p8gys27jk4kl6d7qcxbca8ligvl-fontconfig-2.14.2-bin
  /nix/store/wyrba0f8h73cb7ik64myqphi7217fz0g-fontconfig-2.14.2-dev
  /nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib
  /nix/store/2f8d23294hw4wcxwy748qrr1279vfk4y-freetype-2.13.0
  /nix/store/0hmvklj0mbhrn8flwbcwivvkv45limhg-freetype-2.13.0-dev
  /nix/store/k0v8ka56mvjfz87gm0d53cly1nyd6wjk-fribidi-1.0.13
  /nix/store/v7v8nfqk27ws422mlman2nvqvcnqp3lx-fribidi-1.0.13-dev
  /nix/store/86kjbdlprq0jsg58z35q6p57rhp3q618-gdk-pixbuf-2.42.10
  /nix/store/wmgyp1frrsdszvwfc7vx7yr2wpbwbi61-gdk-pixbuf-2.42.10-dev
  /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4
  /nix/store/rp8r9wiq1pcv6wmxi11f8ak87w9agk1c-glib-2.76.4-bin
  /nix/store/dcwr090bqdp45z21cdzx6pngacch97mb-glib-2.76.4-dev
  /nix/store/jgf35pkdsp8m1m76hqsjmzn3vd5k9jsr-glibc-iconv-2.37
  /nix/store/g395hlxw374vpq07bv8kxww0n5qik42v-gmp-with-cxx-6.2.1
  /nix/store/h79y2816ywa13l2wjp9iczkl7wpy93wk-gmp-with-cxx-6.2.1-dev
  /nix/store/7ci47x22cjxr553wbnxmqjizr2iqmb20-gnupg-2.4.1
  /nix/store/g2drg286gy7q2d6qjv88vg4s1q1bcxp8-gnutls-3.8.0
  /nix/store/k79bvc4w4mch1xw2kwvv751sr76dxdca-gobject-introspection-1.76.1
  /nix/store/1akf3jnprkwn4y415pga0jqi03wqkn62-graphite2-1.3.14
  /nix/store/b8dz2wfxj33ivrq39ga8h0ails3qv3li-graphite2-1.3.14-dev
  /nix/store/7qbg24mxdpn0alw48gh6k3bjxw41n789-gsettings-desktop-schemas-44.0
  /nix/store/ccrwazlrwckvic16mi64z75cppx0ll3h-gtk+3-3.24.38
  /nix/store/2xm5rq23mqbsz00g719qymq6fcnpz3cr-gtk+3-3.24.38-dev
  /nix/store/np957jsrdnbv70ny47xlln26lhdxkcbk-harfbuzz-7.3.0
  /nix/store/0l5dw7qzvfwa25nkm5zggz4icb5iyqnz-harfbuzz-7.3.0-dev
  /nix/store/rxml23ajx5nc77gk79am5r9s6xm4d1ql-hwdata-0.372
  /nix/store/6i4vwgsiqp8jd8pb8cgf99sx8081rmsj-icu4c-73.2
  /nix/store/db79xky20dvsvs5546ffpv5db70yjlxq-icu4c-73.2-dev
  /nix/store/rzly29azg8a4b5134g1lcmdyvhxfn79x-iptables-1.8.9
  /nix/store/cpz99v478n514060ca00h4ssngzdng0z-iso-codes-4.15.0
  /nix/store/kxl30ksvir0579s252wfjy8xmis8514j-json-c-0.16
  /nix/store/w6gbfc25rlvgvw7sid9clvva8zkzmxbq-json-glib-1.6.6
  /nix/store/99nvwvq52hcqqp0wdh81fhprwjkxpx4d-libGL-1.6.0
  /nix/store/7y7plvhsnpb841zd0fwk2q5sp9ah2n6v-libGL-1.6.0-dev
  /nix/store/baihcndar37s91yzv043548zxd90kmwk-libICE-1.1.1
  /nix/store/5p2jkksnh5vnrzm7qc948kg555fbr8c8-libICE-1.1.1-dev
  /nix/store/4m3r20zsl03fa3c3r6358xrnwaxa8n2a-libSM-1.2.4
  /nix/store/vvhfxrmhz4xdmlq35n7x29av7bnhq97d-libSM-1.2.4-dev
  /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6
  /nix/store/iwnn064wbl64f9vq5gh35y06grr55633-libX11-1.8.6-dev
  /nix/store/mwy5l9wmldfd9fwi3hxx2n8i7xgam40y-libXScrnSaver-1.2.4
  /nix/store/10xhalx3x9vqkq0gi5qg43nlgn2vqs8n-libXau-1.0.11
  /nix/store/342w4jvqzsbl0py83r1s6vvhjw109m86-libXau-1.0.11-dev
  /nix/store/63108bkwhrz8n7kwl27qrx839nz92vgy-libXcomposite-0.4.6
  /nix/store/9xijzigr2syzsmgxzl5rh0hphg9jsbi8-libXcomposite-0.4.6-dev
  /nix/store/k99gv1xmg2sqfbbv4vmwqaxb8r2vjwgv-libXcursor-1.2.1
  /nix/store/dyg4wgwdlwqafdpdw5lgh2imgrp8msf7-libXcursor-1.2.1-dev
  /nix/store/nv5y3ilfm98ic0i7qdhy01l0axlvnipd-libXdamage-1.1.6
  /nix/store/aa2rxjvb86gv2vqjmhvigahn49lmssnm-libXdamage-1.1.6-dev
  /nix/store/rqhrdczzdlj43xlsp3fz73r0d5i0pqxs-libXdmcp-1.1.4
  /nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5
  /nix/store/1b62rr75sfz00qixad3s4s2zj0c3g8q9-libXext-1.3.5-dev
  /nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1
  /nix/store/1fw57mnvgrvz9qr17s924gwjrlp0lmhy-libXfixes-6.0.1-dev
  /nix/store/r5iy1ykllpi6jd4x9n1h2v146kdvjdyp-libXft-2.3.8
  /nix/store/c34f42acdgwgwk67bf7gbwmmv4x31290-libXft-2.3.8-dev
  /nix/store/vv14klacqsfhcb7w286v3s8l86h9675b-libXi-1.8.1
  /nix/store/s8filxypfn1c32vcvq6mzxyds00cp52n-libXi-1.8.1-dev
  /nix/store/sc1kz1fa31zm9qf4xdj5qvslv2j7x3b3-libXinerama-1.1.5
  /nix/store/13p48hi1bfgpwgbqqx3s6c0i126gvv96-libXinerama-1.1.5-dev
  /nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3
  /nix/store/934sv370is7ri1qrdlaqah55y4qy2mch-libXrandr-1.5.3-dev
  /nix/store/pcpfgg9vvsgy14jg7lxwzrv8aglcf6a2-libXrender-0.9.11
  /nix/store/l3p1s1pvsjna01l3p39rzp86aw38jpxl-libXrender-0.9.11-dev
  /nix/store/rc5ryhnsa8smyqgmjqxj6hv55shrl23s-libXtst-1.2.4
  /nix/store/9bafzgxz67zv7mzcn2irxyid4p0bfmqm-libXxf86vm-1.1.5
  /nix/store/gafr216qwcxcjjibqlpkzv9icsw5n1ac-libXxf86vm-1.1.5-dev
  /nix/store/5lc09pslyr0dkzdw3mdwwq0s28nibgwl-libapparmor-3.1.6
  /nix/store/vniwr30m4i5752fiiimgibk1n1cvyaf9-libargon2-20190702
  /nix/store/00j9aq32wgbrx7lwi1iixrkh42q61f7a-libassuan-2.5.6
  /nix/store/qadx3cf4vmlf69pkyazjyxnqjh2k725v-libbpf-1.2.2
  /nix/store/4lwsir6n5a54cdajh7idg6ib6d23ryyy-libcap-2.69
  /nix/store/f2px1qpcxvwa2ri6jwdadhgbnp59fcyn-libcap-2.69-dev
  /nix/store/vw2psvixr0901ndvh3caxcnn84pwbvyy-libcap-ng-0.8.3
  /nix/store/4x9pamm2wc5zfbcgr96n39xx2a6yw5zl-libcbor-unstable-2023-01-29
  /nix/store/ka9gjayq7a71669473ssz8flm1h88iq5-libdaemon-0.14
  /nix/store/rv4i8hffwnwihpk9pixzdikbhjyypflk-libdatrie-2019-12-20-lib
  /nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0
  /nix/store/myfmi237izljrxwsqk9gpv04v0ljw8ix-libdeflate-1.18
  /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115
  /nix/store/vv5sb2y4p037iqxisxh91ms1n56zj6g6-libdrm-2.4.115-bin
  /nix/store/97wscg8jvqd2y3g1xs9yksyd3aks1l4l-libdrm-2.4.115-dev
  /nix/store/zn8x1pr579kiwmkxkaxmxi8d7hmp486z-libelf-0.8.13
  /nix/store/51gxap21wrw52kvmskdg9p8x5h2yazhn-libepoxy-1.5.10
  /nix/store/ca28pl5zb56ffnk8a2wf38qw2fqx4iwc-libevent-2.1.12
  /nix/store/psrfz91a8f2gpd1zw2ary7fzk77pn8m9-libffi-3.4.4-dev
  /nix/store/4ayn4hlrnjpgc6sf7d43rs079gdnx10v-libfido2-1.13.0
  /nix/store/q2jypw35p276p27vi0ir3r7j969xnsd5-libgcrypt-1.10.2
  /nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0
  /nix/store/dhhsz3fri1w2ahxls3svczvq499dab5b-libglvnd-1.6.0-dev
  /nix/store/3hgsdgr8ssc2i3a4wz5arzz2lcy80mdw-libgpg-error-1.47
  /nix/store/3ipnrhk0qxdwxy2xdsyxsarcwfj5d40i-libgpg-error-1.47-dev
  /nix/store/9910v7yb5zqbw9xpj3dic1f42ggcs6k9-libjpeg-turbo-2.1.5.1
  /nix/store/c2x2fz0g6n1s2441xlgh8s153hi4j3gx-libjpeg-turbo-2.1.5.1-bin
  /nix/store/6qqnfjv51qf2xpasssjnsk55sq7072ij-libjpeg-turbo-2.1.5.1-dev
  /nix/store/a9hxvd7pvc22w9lqgw0xmpbgszks93v3-libkrb5-1.20.1
  /nix/store/0vqsfnj0ykpy36yg4qgaa6nx82hpxncs-libkrb5-1.20.1-dev
  /nix/store/802yzs1hibw8qdvg24y9vm6h7v0gc1a1-libmicrohttpd-0.9.71
  /nix/store/fchqg3ycqyhisk5kgjc3wrvz4gh1sn58-libmnl-1.0.5
  /nix/store/0xpmks5q415jjs1nrpzxmr0nay9ahpsh-libnetfilter_conntrack-1.0.9
  /nix/store/sd538i13ffli70pkyqkx6n57j0rhyj0n-libnfnetlink-1.0.2
  /nix/store/qd3ifplxa7wnjy95bj3qcr7a78cxb5fv-libnftnl-1.2.6
  /nix/store/vp396zm3c21y2pqppamkdf5wpg18hq8l-libnl-3.7.0
  /nix/store/m9f9gjqdf405mk1icrwazi04adpfcpcz-libnotify-0.8.2
  /nix/store/a1lb2s5rd8azsfp8kizgc11mih1rl7b4-libnotify-0.8.2-dev
  /nix/store/kjnz4xb5gy11mmpmf8z13grng0w3nm62-libpaper-1.1.28
  /nix/store/sinavb2hzawa30gjjf5jsfb3djh8pkv5-libpcap-1.10.4
  /nix/store/1sqigjvgjxzgg93sb5sqm5xsbiyf52wx-libpciaccess-0.17
  /nix/store/rn9lzk6ai1yw3bd58rn03x8zxasjkfcj-libpng-apng-1.6.39
  /nix/store/f3jyai3d044zhyccgzwpsrgvv9hk3x5g-libpng-apng-1.6.39-dev
  /nix/store/8g6wi4hiakznivmmzk3ariynsnvh8m2p-libpsl-0.21.2
  /nix/store/a776j4gyqxignka9y0prnqf3scysk5k0-librsvg-2.56.2
  /nix/store/wv9a8mxpzpjh4bghvd1v6hkf8dk1yrnn-librsvg-2.56.2-dev
  /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5
  /nix/store/qpq86jx9xjf60ak4ksnjgslcxmg2zd6v-libsecret-0.20.5-dev
  /nix/store/4a7gi10k8ncxzinf2bc2rp88s1ww718f-libselinux-3.3
  /nix/store/n3ydg0mvvbkmiy8yr6ifxdl2ywjjlsci-libsoup-2.74.3
  /nix/store/9xysjbc8ibnr9q7xh91lk2kjncf28xsc-libsoup-3.4.2
  /nix/store/hcvb0sv0pxrxyidpdmnp9wa8khlmd4f1-libssh2-1.11.0
  /nix/store/p62ldxkbnaii3xjnfrf4hb03i1mj4zji-libssh2-1.11.0-dev
  /nix/store/g7vxlxllbqzzm8z547mklzp7zr33lp8p-libtasn1-4.19.0
  /nix/store/x88anmzcik6bzyxfhygxabqq224imydn-libthai-0.1.29
  /nix/store/rs74n2ky84pnkgyr1kbknzkxr2xaackl-libtiff-4.5.1
  /nix/store/182nbr1cmc57vzgn3rxwqpsbrhmcndz8-libtiff-4.5.1-bin
  /nix/store/k6r7ngiajim3pri29i1h7jb4ay704nrr-libtiff-4.5.1-dev
  /nix/store/0k5r0wil3mfz5z0nqxiajn361brz6yij-libusb-1.0.26
  /nix/store/c70parvipldqrfip3cmdq6xdxrpk2scd-libuv-1.46.0
  /nix/store/3sj7ka634hlvdmywr9nndffvk9hiw247-libuv-1.46.0-dev
  /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15
  /nix/store/rajz7cwgps902ddi0pj6n3yvca1yxhsc-libxcb-1.15-dev
  /nix/store/75chb8228pvmizwl1p3rjgm5kbwrmkd3-libxkbcommon-1.5.0
  /nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2
  /nix/store/8ca24c4bqz36lcg8a5mz8njy5dffwf3a-libxkbfile-1.1.2-dev
  /nix/store/bdvb8hqlzfvd2l7hihck3v42xz6vg1y9-libxshmfence-1.3.2
  /nix/store/s1a62r4vmyr8hfc1crfgslbghdkqm4h8-libxshmfence-1.3.2-dev
  /nix/store/pikh0rbh9bagfvzxpvgjjqysx5b2nclw-linux-pam-1.5.2
  /nix/store/yags2ynkif8jmn0x42fzzdkl6xnzhlk9-lvm2-2.03.21-lib
  /nix/store/89c3swjs8fd7xcqh2yiz1rmpr1mh1ff1-make-shell-wrapper-hook
  /nix/store/nq4sswzl0k7xy3dhngk66i90fgh82dmf-mesa-23.1.3
  /nix/store/ika1ii13vx6pa2drjjf7hwhnk3al6k4z-mesa-23.1.3-dev
  /nix/store/4dgcgsz4mqsfcjjck0chai555l80zms0-mirrors-list
  /nix/store/hyxj4fa70aw247q29gs08yjwcdq1r3gs-nettle-3.9.1
  /nix/store/82b0s9mvjz0gkafhywprcfdpckd7r57w-nghttp2-1.51.0
  /nix/store/z9jg4ywz74x7yyn3rbkzr5hkzlfb9dcy-nghttp2-1.51.0-bin
  /nix/store/s8gq4zk44d6y7c6ddi34jh6xiaab883f-nghttp2-1.51.0-dev
  /nix/store/ssq2fnwf1vay6yz2jlj2q3v5j7xg9wzk-nghttp2-1.51.0-lib
  /nix/store/y85811fai07h16xqwh99wnql0cwgb17c-nodejs-18.16.1
  /nix/store/3pjqi5qzdsj41c7p0wkjkxyg318bgsc0-npth-1.6
  /nix/store/3brpp1dwczyzlhx9ld1vmxqcbxnda3v8-nspr-4.35
  /nix/store/1rbndhp9h4ap0qj047l3x61klf7pam2f-nspr-4.35-dev
  /nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90
  /nix/store/qkwnpkky5kll0n51s7pbya4r68ylm2w2-nss-3.90-dev
  /nix/store/3ggyk4djg77igi34fhmzy1b19dnzxwrm-openssl-3.0.9
  /nix/store/d455si8nvja5plddabkd3i25nhxmg0xb-openssl-3.0.9-bin
  /nix/store/gydqrnz7kzlkamxmq16s0x5jhzk22axq-openssl-3.0.9-dev
  /nix/store/cdykjzn7yribbq5vvfm21lyqgwlnkfhf-p11-kit-0.25.0
  /nix/store/bp1rz4mcz49c3kr92xf7j3r8crsgd5pl-pango-1.50.14
  /nix/store/hfs6hznz9sxn6ykki8i0dlyvc040kq0h-pango-1.50.14-bin
  /nix/store/ygca8fpm6ad5wva2cx88kc56s5xyh13a-pango-1.50.14-dev
  /nix/store/0fi44a95ihjfrnmcn7w93vrcd9aghd1s-pcre-8.45
  /nix/store/2pm1i1asgzqa24q8hbpv37r0pirdp9fl-pcsclite-1.9.5
  /nix/store/gyyjf66hpmqqza2y6c5pj4flp2kzkzgr-pixman-0.42.2
  /nix/store/q1zfr39py5hbwazqhhw7qfap7hxxxl2a-publicsuffix-list-unstable-2023-02-16
  /nix/store/daihizmbqdwn1yzb0lj3y812v1v4xnbj-python3-3.10.12-env
  /nix/store/v43i840aawx4w6yyms86nxpc6yncclw1-python3.10-pyelftools-0.29
  /nix/store/nsg0axicv966138r9x1zy9dxjhvd1ywi-ripgrep-13.0.0
  /nix/store/wz1p1msj2jpnwcn1xw2vy3rcjf6isrwb-shadow-4.13
  /nix/store/rgg1kfnqlmmsh23x9jaamfm7dyhvizwp-shared-mime-info-2.2
  /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6
  /nix/store/yxlfl30gcx0f3fcmq2jzcr8flpl1ifmd-systemd-253.6-dev
  /nix/store/4zqk2j22vipqa8fdxvygy4kqdv29m1yl-tcb-1.2
  /nix/store/dvy6y1zjv3rkgkdsyf7v99j958r2i7ww-tpm2-tss-4.0.1
  /nix/store/grcgyriasnmrf8qi10jyqh5a67j1lb7x-tracker-3.5.3
  /nix/store/fqnigpbj99jjb8mxdqzkxq6dlgi763gm-unbound-1.17.1-lib
  /nix/store/gmpgfy5vcrfp4yjdyghlcbbn2bw8fj9y-unzip-6.0
  /nix/store/b4abyrvd4kz8ax759w6ji07sbw3i3mjp-util-linux-minimal-2.39
  /nix/store/f07n2dh25lisrk9yf3w8k8ljscgk0q3y-util-linux-minimal-2.39-bin
  /nix/store/ic68wvyi67gh4jrlzprmlc1w876a4zlz-util-linux-minimal-2.39-dev
  /nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0
  /nix/store/bg5khwyf890dq163c9pcd39qkkan3z6f-wayland-1.22.0-bin
  /nix/store/3p63q4i9xqbn4wzbq49ymx1swcm4pws2-wayland-1.22.0-dev
  /nix/store/w5sfwhsizs975i9v26mc8jd1y16w7i4z-wayland-protocols-1.32
  /nix/store/arx54pa4bcmh8z3ndv6z6qvwkh13pv2a-wrap-gapps-hook
  /nix/store/c8hv48vvz8d9k8p10b82fnk27a5hkyw6-xcb-util-0.4.1
  /nix/store/ijqyzqphndv8ssw65hsjya4r4fw98sdn-xcb-util-0.4.1-dev
  /nix/store/k0acsj07fa9b2khcln4m3cpjjn80jcky-xkeyboard-config-2.39
  /nix/store/mnvmmh07wvh1mqs4vn8yglqy1fm20zrj-xorgproto-2023.2
  /nix/store/xqdn338zd656x73zr8z56l68qvm5my0g-xz-5.4.3-dev
copying path '/nix/store/0xy4cjq37igycw2aldpi8k09ljkrx4v2-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/7qbg24mxdpn0alw48gh6k3bjxw41n789-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mnvmmh07wvh1mqs4vn8yglqy1fm20zrj-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b4abyrvd4kz8ax759w6ji07sbw3i3mjp-util-linux-minimal-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/w5sfwhsizs975i9v26mc8jd1y16w7i4z-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/ml8b8xg266nkp55cib9wxr01lzfwsrid-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5gvpk01q55l5fln3zxblgfj8kkh6ghp6-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/r6z7mrq1hbim0hafwk3gwm98x039s26v-audit-3.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pl74gzzdjagqybwg4srwgvg233rxg12d-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s6gqikjb9cv6ybkax8spfdva4p02pzyl-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/cpz99v478n514060ca00h4ssngzdng0z-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c3dkhyvz80kimcvhkjypz4w08wbygr0g-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/gmpgfy5vcrfp4yjdyghlcbbn2bw8fj9y-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nsg0axicv966138r9x1zy9dxjhvd1ywi-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0h9vgjbmpq8akq3iika3jhah1wln4l0p-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qxdwsjjlah6f36nvd1rfdaxafjp446zc-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/986ma3psb6h0664xkpavm74yrzm8np64-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/z2sp5fpkzd65knb9ak45bl2q7cqfp4m2-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/79zy6pgvbxzc593hyhzxd00kk8y0v6c1-curl-8.1.2-man' from 'https://cache.nixos.org'...
copying path '/nix/store/k0v8ka56mvjfz87gm0d53cly1nyd6wjk-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/yl01rd58vp4m8bbhkihpk132cprfmx6f-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/jgf35pkdsp8m1m76hqsjmzn3vd5k9jsr-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/g395hlxw374vpq07bv8kxww0n5qik42v-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1akf3jnprkwn4y415pga0jqi03wqkn62-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/f4wz513bhxc3gb0qx8284hls3m211qaq-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/rxml23ajx5nc77gk79am5r9s6xm4d1ql-hwdata-0.372' from 'https://cache.nixos.org'...
copying path '/nix/store/6i4vwgsiqp8jd8pb8cgf99sx8081rmsj-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cfi1n1k506i1cizg6mxf6bbi99lqxac9-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lx9246pvhv6snsqp7h348d8273fx26fh-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kxl30ksvir0579s252wfjy8xmis8514j-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/baihcndar37s91yzv043548zxd90kmwk-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v7v8nfqk27ws422mlman2nvqvcnqp3lx-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/10xhalx3x9vqkq0gi5qg43nlgn2vqs8n-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/0kp5iizg5gnxm3flx8q74w0kbalad1x8-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/rqhrdczzdlj43xlsp3fz73r0d5i0pqxs-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/b8dz2wfxj33ivrq39ga8h0ails3qv3li-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h79y2816ywa13l2wjp9iczkl7wpy93wk-gmp-with-cxx-6.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4gb8dw99hmz1n84ribm5ra4lzbvyw45z-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5lc09pslyr0dkzdw3mdwwq0s28nibgwl-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vniwr30m4i5752fiiimgibk1n1cvyaf9-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/qadx3cf4vmlf69pkyazjyxnqjh2k725v-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4lwsir6n5a54cdajh7idg6ib6d23ryyy-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/vw2psvixr0901ndvh3caxcnn84pwbvyy-libcap-ng-0.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ka9gjayq7a71669473ssz8flm1h88iq5-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/342w4jvqzsbl0py83r1s6vvhjw109m86-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4x9pamm2wc5zfbcgr96n39xx2a6yw5zl-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/5p2jkksnh5vnrzm7qc948kg555fbr8c8-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rv4i8hffwnwihpk9pixzdikbhjyypflk-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/myfmi237izljrxwsqk9gpv04v0ljw8ix-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/4m3r20zsl03fa3c3r6358xrnwaxa8n2a-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zn8x1pr579kiwmkxkaxmxi8d7hmp486z-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/3hgsdgr8ssc2i3a4wz5arzz2lcy80mdw-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/f2px1qpcxvwa2ri6jwdadhgbnp59fcyn-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ca28pl5zb56ffnk8a2wf38qw2fqx4iwc-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/a9hxvd7pvc22w9lqgw0xmpbgszks93v3-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vvhfxrmhz4xdmlq35n7x29av7bnhq97d-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9910v7yb5zqbw9xpj3dic1f42ggcs6k9-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kjnz4xb5gy11mmpmf8z13grng0w3nm62-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/fchqg3ycqyhisk5kgjc3wrvz4gh1sn58-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/sd538i13ffli70pkyqkx6n57j0rhyj0n-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1sqigjvgjxzgg93sb5sqm5xsbiyf52wx-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/psrfz91a8f2gpd1zw2ary7fzk77pn8m9-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vp396zm3c21y2pqppamkdf5wpg18hq8l-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g7vxlxllbqzzm8z547mklzp7zr33lp8p-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rn9lzk6ai1yw3bd58rn03x8zxasjkfcj-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/0k5r0wil3mfz5z0nqxiajn361brz6yij-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/x88anmzcik6bzyxfhygxabqq224imydn-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/bdvb8hqlzfvd2l7hihck3v42xz6vg1y9-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/c70parvipldqrfip3cmdq6xdxrpk2scd-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pikh0rbh9bagfvzxpvgjjqysx5b2nclw-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0xpmks5q415jjs1nrpzxmr0nay9ahpsh-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/2f8d23294hw4wcxwy748qrr1279vfk4y-freetype-2.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qd3ifplxa7wnjy95bj3qcr7a78cxb5fv-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/f3jyai3d044zhyccgzwpsrgvv9hk3x5g-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3ipnrhk0qxdwxy2xdsyxsarcwfj5d40i-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3sj7ka634hlvdmywr9nndffvk9hiw247-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yags2ynkif8jmn0x42fzzdkl6xnzhlk9-lvm2-2.03.21-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/s1a62r4vmyr8hfc1crfgslbghdkqm4h8-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/00j9aq32wgbrx7lwi1iixrkh42q61f7a-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/89c3swjs8fd7xcqh2yiz1rmpr1mh1ff1-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/vv5sb2y4p037iqxisxh91ms1n56zj6g6-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4dgcgsz4mqsfcjjck0chai555l80zms0-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/q2jypw35p276p27vi0ir3r7j969xnsd5-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/c2x2fz0g6n1s2441xlgh8s153hi4j3gx-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/82b0s9mvjz0gkafhywprcfdpckd7r57w-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z9jg4ywz74x7yyn3rbkzr5hkzlfb9dcy-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rs74n2ky84pnkgyr1kbknzkxr2xaackl-libtiff-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hyxj4fa70aw247q29gs08yjwcdq1r3gs-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/97wscg8jvqd2y3g1xs9yksyd3aks1l4l-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rajz7cwgps902ddi0pj6n3yvca1yxhsc-libxcb-1.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nq4sswzl0k7xy3dhngk66i90fgh82dmf-mesa-23.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ssq2fnwf1vay6yz2jlj2q3v5j7xg9wzk-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3brpp1dwczyzlhx9ld1vmxqcbxnda3v8-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/3pjqi5qzdsj41c7p0wkjkxyg318bgsc0-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7i5wh1691f5zxcf1md3wdzyvn9m0fd71-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s8gq4zk44d6y7c6ddi34jh6xiaab883f-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3ggyk4djg77igi34fhmzy1b19dnzxwrm-openssl-3.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/sinavb2hzawa30gjjf5jsfb3djh8pkv5-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6qqnfjv51qf2xpasssjnsk55sq7072ij-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cdykjzn7yribbq5vvfm21lyqgwlnkfhf-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0vqsfnj0ykpy36yg4qgaa6nx82hpxncs-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/182nbr1cmc57vzgn3rxwqpsbrhmcndz8-libtiff-4.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/1rbndhp9h4ap0qj047l3x61klf7pam2f-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0fi44a95ihjfrnmcn7w93vrcd9aghd1s-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/gyyjf66hpmqqza2y6c5pj4flp2kzkzgr-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0hmvklj0mbhrn8flwbcwivvkv45limhg-freetype-2.13.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2pm1i1asgzqa24q8hbpv37r0pirdp9fl-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/q1zfr39py5hbwazqhhw7qfap7hxxxl2a-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/v43i840aawx4w6yyms86nxpc6yncclw1-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/7ci47x22cjxr553wbnxmqjizr2iqmb20-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4ayn4hlrnjpgc6sf7d43rs079gdnx10v-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4zqk2j22vipqa8fdxvygy4kqdv29m1yl-tcb-1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sjmf7p8gys27jk4kl6d7qcxbca8ligvl-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fqnigpbj99jjb8mxdqzkxq6dlgi763gm-unbound-1.17.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dvy6y1zjv3rkgkdsyf7v99j958r2i7ww-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bg5khwyf890dq163c9pcd39qkkan3z6f-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wz1p1msj2jpnwcn1xw2vy3rcjf6isrwb-shadow-4.13' from 'https://cache.nixos.org'...
copying path '/nix/store/8g6wi4hiakznivmmzk3ariynsnvh8m2p-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wyrba0f8h73cb7ik64myqphi7217fz0g-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c8hv48vvz8d9k8p10b82fnk27a5hkyw6-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4a7gi10k8ncxzinf2bc2rp88s1ww718f-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/rzly29azg8a4b5134g1lcmdyvhxfn79x-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/3p63q4i9xqbn4wzbq49ymx1swcm4pws2-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k0acsj07fa9b2khcln4m3cpjjn80jcky-xkeyboard-config-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/ijqyzqphndv8ssw65hsjya4r4fw98sdn-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/daihizmbqdwn1yzb0lj3y812v1v4xnbj-python3-3.10.12-env' from 'https://cache.nixos.org'...
copying path '/nix/store/xqdn338zd656x73zr8z56l68qvm5my0g-xz-5.4.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/63108bkwhrz8n7kwl27qrx839nz92vgy-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/iwnn064wbl64f9vq5gh35y06grr55633-libX11-1.8.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k6r7ngiajim3pri29i1h7jb4ay704nrr-libtiff-4.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pcpfgg9vvsgy14jg7lxwzrv8aglcf6a2-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1b62rr75sfz00qixad3s4s2zj0c3g8q9-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mwy5l9wmldfd9fwi3hxx2n8i7xgam40y-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1fw57mnvgrvz9qr17s924gwjrlp0lmhy-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sc1kz1fa31zm9qf4xdj5qvslv2j7x3b3-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/vv14klacqsfhcb7w286v3s8l86h9675b-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nv5y3ilfm98ic0i7qdhy01l0axlvnipd-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/db79xky20dvsvs5546ffpv5db70yjlxq-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s4a3cb4w53pi92ciiwzf61nq2rmr8c1s-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4' from 'https://cache.nixos.org'...
copying path '/nix/store/r5iy1ykllpi6jd4x9n1h2v146kdvjdyp-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/g2drg286gy7q2d6qjv88vg4s1q1bcxp8-gnutls-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/aa2rxjvb86gv2vqjmhvigahn49lmssnm-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k99gv1xmg2sqfbbv4vmwqaxb8r2vjwgv-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9xijzigr2syzsmgxzl5rh0hphg9jsbi8-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s8filxypfn1c32vcvq6mzxyds00cp52n-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4dvigfdx8qyvl4vkw9qic2hnmln75ic5-dbus-1.14.8' from 'https://cache.nixos.org'...
copying path '/nix/store/rc5ryhnsa8smyqgmjqxj6hv55shrl23s-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/13p48hi1bfgpwgbqqx3s6c0i126gvv96-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l3p1s1pvsjna01l3p39rzp86aw38jpxl-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9bafzgxz67zv7mzcn2irxyid4p0bfmqm-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/8ca24c4bqz36lcg8a5mz8njy5dffwf3a-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/dyg4wgwdlwqafdpdw5lgh2imgrp8msf7-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f07n2dh25lisrk9yf3w8k8ljscgk0q3y-util-linux-minimal-2.39-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hcvb0sv0pxrxyidpdmnp9wa8khlmd4f1-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d455si8nvja5plddabkd3i25nhxmg0xb-openssl-3.0.9-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/802yzs1hibw8qdvg24y9vm6h7v0gc1a1-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/y85811fai07h16xqwh99wnql0cwgb17c-nodejs-18.16.1' from 'https://cache.nixos.org'...
copying path '/nix/store/75chb8228pvmizwl1p3rjgm5kbwrmkd3-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gafr216qwcxcjjibqlpkzv9icsw5n1ac-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6' from 'https://cache.nixos.org'...
copying path '/nix/store/934sv370is7ri1qrdlaqah55y4qy2mch-libXrandr-1.5.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c34f42acdgwgwk67bf7gbwmmv4x31290-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dlj6ph90bmlqi3wl9snw8jn9072hrhh7-dbus-1.14.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3whscbxw9z4mk95z5dn3075z7nlpvdl6-curl-8.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gydqrnz7kzlkamxmq16s0x5jhzk22axq-openssl-3.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dhhsz3fri1w2ahxls3svczvq499dab5b-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/99nvwvq52hcqqp0wdh81fhprwjkxpx4d-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ic68wvyi67gh4jrlzprmlc1w876a4zlz-util-linux-minimal-2.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qkwnpkky5kll0n51s7pbya4r68ylm2w2-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xvlkwxa5xwq6rbfs55sq0s9d543qkxaa-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hg0iba5aid4m3av3pqhj3xf93hza4d7g-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7kyb9i6jnd5jyxx04wh9y1zzmbphdf1l-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/86kjbdlprq0jsg58z35q6p57rhp3q618-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/rp8r9wiq1pcv6wmxi11f8ak87w9agk1c-glib-2.76.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/w6gbfc25rlvgvw7sid9clvva8zkzmxbq-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/np957jsrdnbv70ny47xlln26lhdxkcbk-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/6kvrjbhmhnzcrxlsxc0dm0zazsm946f2-asar-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/51gxap21wrw52kvmskdg9p8x5h2yazhn-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/n3ydg0mvvbkmiy8yr6ifxdl2ywjjlsci-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/z4jx7azf3nf85m9f9w7c1ig404r8nakp-curl-8.1.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7y7plvhsnpb841zd0fwk2q5sp9ah2n6v-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9xysjbc8ibnr9q7xh91lk2kjncf28xsc-libsoup-3.4.2' from 'https://cache.nixos.org'...
building '/nix/store/b9717pg9v3chxb1h8d4k8jisf6awh88i-code-url-handler.desktop.drv'...
building '/nix/store/53ny8mashjm2y828mg4qpmghwk8fnxc9-code.desktop.drv'...
copying path '/nix/store/dcwr090bqdp45z21cdzx6pngacch97mb-glib-2.76.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ika1ii13vx6pa2drjjf7hwhnk3al6k4z-mesa-23.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rgg1kfnqlmmsh23x9jaamfm7dyhvizwp-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p62ldxkbnaii3xjnfrf4hb03i1mj4zji-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0b9yjr4ddbwwn6x5rmwqrx53ajpvrk79-curl-8.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k79bvc4w4mch1xw2kwvv751sr76dxdca-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
/nix/store/7wqn58ql8v39zyavl65xm9mbjp3lbdjr-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
building '/nix/store/9zwxliy41lg6mmj4fp257v01vfwa4yv3-VSCode_1.80.2_linux-x64.tar.gz.drv'...
/nix/store/igbqcqn4mv8qjm5hwc5iskq8sd7aq4j4-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/1lyz93i3n2hp9whal1pfspka314525f9-cups-2.4.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/m9f9gjqdf405mk1icrwazi04adpfcpcz-libnotify-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bp1rz4mcz49c3kr92xf7j3r8crsgd5pl-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/0l5dw7qzvfwa25nkm5zggz4icb5iyqnz-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qpq86jx9xjf60ak4ksnjgslcxmg2zd6v-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sfw83wf115jb435rbqql9apmvd2l4y2i-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wmgyp1frrsdszvwfc7vx7yr2wpbwbi61-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a1lb2s5rd8azsfp8kizgc11mih1rl7b4-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/grcgyriasnmrf8qi10jyqh5a67j1lb7x-tracker-3.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hfs6hznz9sxn6ykki8i0dlyvc040kq0h-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/a776j4gyqxignka9y0prnqf3scysk5k0-librsvg-2.56.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ygca8fpm6ad5wva2cx88kc56s5xyh13a-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8hdcnp0qk9kkb429ygxh6fklc6j9xg2a-cups-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/yxlfl30gcx0f3fcmq2jzcr8flpl1ifmd-systemd-253.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.80.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/ccrwazlrwckvic16mi64z75cppx0ll3h-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/kry0a309dr7jm1y9vpkggl0pxpd1a2sc-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...
100   134  100   134    0     0   1668      0 --:--:-- --:--:-- --:--:--  1675
copying path '/nix/store/82p8xgcrb9qn01rabzh6a200yvh4kqhk-cups-2.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wv9a8mxpzpjh4bghvd1v6hkf8dk1yrnn-librsvg-2.56.2-dev' from 'https://cache.nixos.org'...
100  129M  100  129M    0     0   183M      0 --:--:-- --:--:-- --:--:--  183M
copying path '/nix/store/2xm5rq23mqbsz00g719qymq6fcnpz3cr-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/arx54pa4bcmh8z3ndv6z6qvwkh13pv2a-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/6329w0q8sjh1i96qb2jsl5qlc0y8ngcx-vscode-1.80.2.drv'...
unpacking sources
unpacking source archive /nix/store/k118dfjixqlf4fw82b72m83f7aqfb3rs-VSCode_1.80.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1690490527 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libEGL.so
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libGLESv2.so
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/code
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/chrome-sandbox
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libffmpeg.so
shrinking /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/chrome_crashpad_handler
checking for references to /build/ in /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2...
patching script interpreter paths in /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash"
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/gmpgfy5vcrfp4yjdyghlcbbn2bw8fj9y-unzip-6.0/lib'),
          PosixPath('/nix/store/s4a3cb4w53pi92ciiwzf61nq2rmr8c1s-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/0kp5iizg5gnxm3flx8q74w0kbalad1x8-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/6kvrjbhmhnzcrxlsxc0dm0zazsm946f2-asar-3.2.0/lib'),
          PosixPath('/nix/store/arx54pa4bcmh8z3ndv6z6qvwkh13pv2a-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/89c3swjs8fd7xcqh2yiz1rmpr1mh1ff1-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/5gvpk01q55l5fln3zxblgfj8kkh6ghp6-die-hook/lib'),
          PosixPath('/nix/store/2xm5rq23mqbsz00g719qymq6fcnpz3cr-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/kry0a309dr7jm1y9vpkggl0pxpd1a2sc-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/dlj6ph90bmlqi3wl9snw8jn9072hrhh7-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/pl74gzzdjagqybwg4srwgvg233rxg12d-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0/lib'),
          PosixPath('/nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/4dvigfdx8qyvl4vkw9qic2hnmln75ic5-dbus-1.14.8/lib'),
          PosixPath('/nix/store/dcwr090bqdp45z21cdzx6pngacch97mb-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/0rnx7rc87hwkbrhsys7mgwq4jw6pz7ma-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib'),
          PosixPath('/nix/store/psrfz91a8f2gpd1zw2ary7fzk77pn8m9-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/9w5faa08asvglqhywg43nrz2vh0asfn0-libffi-3.4.4/lib'),
          PosixPath('/nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/lib'),
          PosixPath('/nix/store/jgf35pkdsp8m1m76hqsjmzn3vd5k9jsr-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/rp8r9wiq1pcv6wmxi11f8ak87w9agk1c-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib'),
          PosixPath('/nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/sfw83wf115jb435rbqql9apmvd2l4y2i-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/wyrba0f8h73cb7ik64myqphi7217fz0g-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/0hmvklj0mbhrn8flwbcwivvkv45limhg-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/0h9vgjbmpq8akq3iika3jhah1wln4l0p-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/g68938vnlm6xgi0iwgxkfh5c508gfzpf-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/nm53mzyb0ndl4mmfjzrwb8vwmgjik4ik-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/1qdxb7x8v5q6jaz0pfm9ja2iird0mw80-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/j2l0z6m40jncm80i33nk0aw2zs2vp5ss-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/ydm4q6zkfhm347caz2jdvq59lgdbb7h2-brotli-1.0.9/lib'),
          PosixPath('/nix/store/f3jyai3d044zhyccgzwpsrgvv9hk3x5g-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/rn9lzk6ai1yw3bd58rn03x8zxasjkfcj-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/2f8d23294hw4wcxwy748qrr1279vfk4y-freetype-2.13.0/lib'),
          PosixPath('/nix/store/sjmf7p8gys27jk4kl6d7qcxbca8ligvl-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/gyyjf66hpmqqza2y6c5pj4flp2kzkzgr-pixman-0.42.2/lib'),
          PosixPath('/nix/store/1b62rr75sfz00qixad3s4s2zj0c3g8q9-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/mnvmmh07wvh1mqs4vn8yglqy1fm20zrj-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/342w4jvqzsbl0py83r1s6vvhjw109m86-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/10xhalx3x9vqkq0gi5qg43nlgn2vqs8n-libXau-1.0.11/lib'),
          PosixPath('/nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib'),
          PosixPath('/nix/store/l3p1s1pvsjna01l3p39rzp86aw38jpxl-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/iwnn064wbl64f9vq5gh35y06grr55633-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/rajz7cwgps902ddi0pj6n3yvca1yxhsc-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib'),
          PosixPath('/nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib'),
          PosixPath('/nix/store/pcpfgg9vvsgy14jg7lxwzrv8aglcf6a2-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/ijqyzqphndv8ssw65hsjya4r4fw98sdn-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/c8hv48vvz8d9k8p10b82fnk27a5hkyw6-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/7y7plvhsnpb841zd0fwk2q5sp9ah2n6v-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/99nvwvq52hcqqp0wdh81fhprwjkxpx4d-libGL-1.6.0/lib'),
          PosixPath('/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/dhhsz3fri1w2ahxls3svczvq499dab5b-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0/lib'),
          PosixPath('/nix/store/v7v8nfqk27ws422mlman2nvqvcnqp3lx-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/k0v8ka56mvjfz87gm0d53cly1nyd6wjk-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/wmgyp1frrsdszvwfc7vx7yr2wpbwbi61-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/k6r7ngiajim3pri29i1h7jb4ay704nrr-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/myfmi237izljrxwsqk9gpv04v0ljw8ix-libdeflate-1.18/lib'),
          PosixPath('/nix/store/6qqnfjv51qf2xpasssjnsk55sq7072ij-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/c2x2fz0g6n1s2441xlgh8s153hi4j3gx-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/9910v7yb5zqbw9xpj3dic1f42ggcs6k9-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/xqdn338zd656x73zr8z56l68qvm5my0g-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/9j8d6ksvsah1iwd7zgj8k6zslzkmx6ka-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/d00zy8wpgbpi3d87b6r7n8zbcgs6maqh-xz-5.4.3/lib'),
          PosixPath('/nix/store/182nbr1cmc57vzgn3rxwqpsbrhmcndz8-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/rs74n2ky84pnkgyr1kbknzkxr2xaackl-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/86kjbdlprq0jsg58z35q6p57rhp3q618-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/7qbg24mxdpn0alw48gh6k3bjxw41n789-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/5p2jkksnh5vnrzm7qc948kg555fbr8c8-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/baihcndar37s91yzv043548zxd90kmwk-libICE-1.1.1/lib'),
          PosixPath('/nix/store/vvhfxrmhz4xdmlq35n7x29av7bnhq97d-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/4m3r20zsl03fa3c3r6358xrnwaxa8n2a-libSM-1.2.4/lib'),
          PosixPath('/nix/store/9xijzigr2syzsmgxzl5rh0hphg9jsbi8-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/1fw57mnvgrvz9qr17s924gwjrlp0lmhy-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/63108bkwhrz8n7kwl27qrx839nz92vgy-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/dyg4wgwdlwqafdpdw5lgh2imgrp8msf7-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/k99gv1xmg2sqfbbv4vmwqaxb8r2vjwgv-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/aa2rxjvb86gv2vqjmhvigahn49lmssnm-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/nv5y3ilfm98ic0i7qdhy01l0axlvnipd-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/s8filxypfn1c32vcvq6mzxyds00cp52n-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/vv14klacqsfhcb7w286v3s8l86h9675b-libXi-1.8.1/lib'),
          PosixPath('/nix/store/934sv370is7ri1qrdlaqah55y4qy2mch-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/ygca8fpm6ad5wva2cx88kc56s5xyh13a-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/0l5dw7qzvfwa25nkm5zggz4icb5iyqnz-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/b8dz2wfxj33ivrq39ga8h0ails3qv3li-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/1akf3jnprkwn4y415pga0jqi03wqkn62-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/np957jsrdnbv70ny47xlln26lhdxkcbk-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/c34f42acdgwgwk67bf7gbwmmv4x31290-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/r5iy1ykllpi6jd4x9n1h2v146kdvjdyp-libXft-2.3.8/lib'),
          PosixPath('/nix/store/hfs6hznz9sxn6ykki8i0dlyvc040kq0h-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/bp1rz4mcz49c3kr92xf7j3r8crsgd5pl-pango-1.50.14/lib'),
          PosixPath('/nix/store/3p63q4i9xqbn4wzbq49ymx1swcm4pws2-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/bg5khwyf890dq163c9pcd39qkkan3z6f-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib'),
          PosixPath('/nix/store/w5sfwhsizs975i9v26mc8jd1y16w7i4z-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/13p48hi1bfgpwgbqqx3s6c0i126gvv96-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/sc1kz1fa31zm9qf4xdj5qvslv2j7x3b3-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/82p8xgcrb9qn01rabzh6a200yvh4kqhk-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/h79y2816ywa13l2wjp9iczkl7wpy93wk-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/g395hlxw374vpq07bv8kxww0n5qik42v-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/1lyz93i3n2hp9whal1pfspka314525f9-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/8hdcnp0qk9kkb429ygxh6fklc6j9xg2a-cups-2.4.6/lib'),
          PosixPath('/nix/store/ccrwazlrwckvic16mi64z75cppx0ll3h-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/wv9a8mxpzpjh4bghvd1v6hkf8dk1yrnn-librsvg-2.56.2-dev/lib'),
          PosixPath('/nix/store/a776j4gyqxignka9y0prnqf3scysk5k0-librsvg-2.56.2/lib'),
          PosixPath('/nix/store/f03dll3arwa0pzp4r5c93wxrrqjqx217-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/ihh5h6znyiyy7lmkkf9bj7k7gqwiq77b-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/bxic6j2whyg3z4h2x3xjyqgp7fl83bnp-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/kcp78dk7h5gcs7d4qss7rbz3skxhzdnn-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/hg0iba5aid4m3av3pqhj3xf93hza4d7g-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/qpq86jx9xjf60ak4ksnjgslcxmg2zd6v-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/mwy5l9wmldfd9fwi3hxx2n8i7xgam40y-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/s1a62r4vmyr8hfc1crfgslbghdkqm4h8-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/bdvb8hqlzfvd2l7hihck3v42xz6vg1y9-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/1x1q5sqa0ilbi8fz7aayk02pjy5g7jhh-gcc-12.3.0/lib'),
          PosixPath('/nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/3ipnrhk0qxdwxy2xdsyxsarcwfj5d40i-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/3hgsdgr8ssc2i3a4wz5arzz2lcy80mdw-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/4gb8dw99hmz1n84ribm5ra4lzbvyw45z-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/f4wz513bhxc3gb0qx8284hls3m211qaq-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/1rbndhp9h4ap0qj047l3x61klf7pam2f-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/3brpp1dwczyzlhx9ld1vmxqcbxnda3v8-nspr-4.35/lib'),
          PosixPath('/nix/store/qkwnpkky5kll0n51s7pbya4r68ylm2w2-nss-3.90-dev/lib'),
          PosixPath('/nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90/lib'),
          PosixPath('/nix/store/rc5ryhnsa8smyqgmjqxj6hv55shrl23s-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/8ca24c4bqz36lcg8a5mz8njy5dffwf3a-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/f2px1qpcxvwa2ri6jwdadhgbnp59fcyn-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/lx9246pvhv6snsqp7h348d8273fx26fh-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/z2sp5fpkzd65knb9ak45bl2q7cqfp4m2-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/0pw2hzr37sw46l5cadw4qb7aw3zxqlbn-attr-2.5.1/lib'),
          PosixPath('/nix/store/r94hyj3a2i5bb6j8i92bdszjiniz5q14-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/4lwsir6n5a54cdajh7idg6ib6d23ryyy-libcap-2.69/lib'),
          PosixPath('/nix/store/yxlfl30gcx0f3fcmq2jzcr8flpl1ifmd-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib'),
          PosixPath('/nix/store/a1lb2s5rd8azsfp8kizgc11mih1rl7b4-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/m9f9gjqdf405mk1icrwazi04adpfcpcz-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/ic68wvyi67gh4jrlzprmlc1w876a4zlz-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/f07n2dh25lisrk9yf3w8k8ljscgk0q3y-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/2wr7gi089kn7jsmk1lhzn2mq9q58i91a-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/97wscg8jvqd2y3g1xs9yksyd3aks1l4l-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/vv5sb2y4p037iqxisxh91ms1n56zj6g6-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/ika1ii13vx6pa2drjjf7hwhnk3al6k4z-mesa-23.1.3-dev/lib'),
          PosixPath('/nix/store/gafr216qwcxcjjibqlpkzv9icsw5n1ac-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/9bafzgxz67zv7mzcn2irxyid4p0bfmqm-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/nq4sswzl0k7xy3dhngk66i90fgh82dmf-mesa-23.1.3/lib'),
          PosixPath('/nix/store/gmpgfy5vcrfp4yjdyghlcbbn2bw8fj9y-unzip-6.0/lib'),
          PosixPath('/nix/store/s4a3cb4w53pi92ciiwzf61nq2rmr8c1s-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/0kp5iizg5gnxm3flx8q74w0kbalad1x8-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/6kvrjbhmhnzcrxlsxc0dm0zazsm946f2-asar-3.2.0/lib'),
          PosixPath('/nix/store/arx54pa4bcmh8z3ndv6z6qvwkh13pv2a-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/89c3swjs8fd7xcqh2yiz1rmpr1mh1ff1-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/5gvpk01q55l5fln3zxblgfj8kkh6ghp6-die-hook/lib'),
          PosixPath('/nix/store/2xm5rq23mqbsz00g719qymq6fcnpz3cr-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/kry0a309dr7jm1y9vpkggl0pxpd1a2sc-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/dlj6ph90bmlqi3wl9snw8jn9072hrhh7-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/pl74gzzdjagqybwg4srwgvg233rxg12d-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0/lib'),
          PosixPath('/nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/4dvigfdx8qyvl4vkw9qic2hnmln75ic5-dbus-1.14.8/lib'),
          PosixPath('/nix/store/dcwr090bqdp45z21cdzx6pngacch97mb-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/0rnx7rc87hwkbrhsys7mgwq4jw6pz7ma-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib'),
          PosixPath('/nix/store/psrfz91a8f2gpd1zw2ary7fzk77pn8m9-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/9w5faa08asvglqhywg43nrz2vh0asfn0-libffi-3.4.4/lib'),
          PosixPath('/nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/lib'),
          PosixPath('/nix/store/jgf35pkdsp8m1m76hqsjmzn3vd5k9jsr-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/rp8r9wiq1pcv6wmxi11f8ak87w9agk1c-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib'),
          PosixPath('/nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/sfw83wf115jb435rbqql9apmvd2l4y2i-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/wyrba0f8h73cb7ik64myqphi7217fz0g-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/0hmvklj0mbhrn8flwbcwivvkv45limhg-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/0h9vgjbmpq8akq3iika3jhah1wln4l0p-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/g68938vnlm6xgi0iwgxkfh5c508gfzpf-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/nm53mzyb0ndl4mmfjzrwb8vwmgjik4ik-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/1qdxb7x8v5q6jaz0pfm9ja2iird0mw80-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/j2l0z6m40jncm80i33nk0aw2zs2vp5ss-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/ydm4q6zkfhm347caz2jdvq59lgdbb7h2-brotli-1.0.9/lib'),
          PosixPath('/nix/store/f3jyai3d044zhyccgzwpsrgvv9hk3x5g-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/rn9lzk6ai1yw3bd58rn03x8zxasjkfcj-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/2f8d23294hw4wcxwy748qrr1279vfk4y-freetype-2.13.0/lib'),
          PosixPath('/nix/store/sjmf7p8gys27jk4kl6d7qcxbca8ligvl-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/gyyjf66hpmqqza2y6c5pj4flp2kzkzgr-pixman-0.42.2/lib'),
          PosixPath('/nix/store/1b62rr75sfz00qixad3s4s2zj0c3g8q9-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/mnvmmh07wvh1mqs4vn8yglqy1fm20zrj-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/342w4jvqzsbl0py83r1s6vvhjw109m86-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/10xhalx3x9vqkq0gi5qg43nlgn2vqs8n-libXau-1.0.11/lib'),
          PosixPath('/nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib'),
          PosixPath('/nix/store/l3p1s1pvsjna01l3p39rzp86aw38jpxl-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/iwnn064wbl64f9vq5gh35y06grr55633-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/rajz7cwgps902ddi0pj6n3yvca1yxhsc-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib'),
          PosixPath('/nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib'),
          PosixPath('/nix/store/pcpfgg9vvsgy14jg7lxwzrv8aglcf6a2-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/ijqyzqphndv8ssw65hsjya4r4fw98sdn-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/c8hv48vvz8d9k8p10b82fnk27a5hkyw6-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/7y7plvhsnpb841zd0fwk2q5sp9ah2n6v-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/99nvwvq52hcqqp0wdh81fhprwjkxpx4d-libGL-1.6.0/lib'),
          PosixPath('/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/dhhsz3fri1w2ahxls3svczvq499dab5b-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0/lib'),
          PosixPath('/nix/store/v7v8nfqk27ws422mlman2nvqvcnqp3lx-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/k0v8ka56mvjfz87gm0d53cly1nyd6wjk-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/wmgyp1frrsdszvwfc7vx7yr2wpbwbi61-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/k6r7ngiajim3pri29i1h7jb4ay704nrr-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/myfmi237izljrxwsqk9gpv04v0ljw8ix-libdeflate-1.18/lib'),
          PosixPath('/nix/store/6qqnfjv51qf2xpasssjnsk55sq7072ij-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/c2x2fz0g6n1s2441xlgh8s153hi4j3gx-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/9910v7yb5zqbw9xpj3dic1f42ggcs6k9-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/xqdn338zd656x73zr8z56l68qvm5my0g-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/9j8d6ksvsah1iwd7zgj8k6zslzkmx6ka-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/d00zy8wpgbpi3d87b6r7n8zbcgs6maqh-xz-5.4.3/lib'),
          PosixPath('/nix/store/182nbr1cmc57vzgn3rxwqpsbrhmcndz8-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/rs74n2ky84pnkgyr1kbknzkxr2xaackl-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/86kjbdlprq0jsg58z35q6p57rhp3q618-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/7qbg24mxdpn0alw48gh6k3bjxw41n789-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/5p2jkksnh5vnrzm7qc948kg555fbr8c8-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/baihcndar37s91yzv043548zxd90kmwk-libICE-1.1.1/lib'),
          PosixPath('/nix/store/vvhfxrmhz4xdmlq35n7x29av7bnhq97d-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/4m3r20zsl03fa3c3r6358xrnwaxa8n2a-libSM-1.2.4/lib'),
          PosixPath('/nix/store/9xijzigr2syzsmgxzl5rh0hphg9jsbi8-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/1fw57mnvgrvz9qr17s924gwjrlp0lmhy-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/63108bkwhrz8n7kwl27qrx839nz92vgy-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/dyg4wgwdlwqafdpdw5lgh2imgrp8msf7-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/k99gv1xmg2sqfbbv4vmwqaxb8r2vjwgv-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/aa2rxjvb86gv2vqjmhvigahn49lmssnm-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/nv5y3ilfm98ic0i7qdhy01l0axlvnipd-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/s8filxypfn1c32vcvq6mzxyds00cp52n-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/vv14klacqsfhcb7w286v3s8l86h9675b-libXi-1.8.1/lib'),
          PosixPath('/nix/store/934sv370is7ri1qrdlaqah55y4qy2mch-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/ygca8fpm6ad5wva2cx88kc56s5xyh13a-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/0l5dw7qzvfwa25nkm5zggz4icb5iyqnz-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/b8dz2wfxj33ivrq39ga8h0ails3qv3li-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/1akf3jnprkwn4y415pga0jqi03wqkn62-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/np957jsrdnbv70ny47xlln26lhdxkcbk-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/c34f42acdgwgwk67bf7gbwmmv4x31290-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/r5iy1ykllpi6jd4x9n1h2v146kdvjdyp-libXft-2.3.8/lib'),
          PosixPath('/nix/store/hfs6hznz9sxn6ykki8i0dlyvc040kq0h-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/bp1rz4mcz49c3kr92xf7j3r8crsgd5pl-pango-1.50.14/lib'),
          PosixPath('/nix/store/3p63q4i9xqbn4wzbq49ymx1swcm4pws2-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/bg5khwyf890dq163c9pcd39qkkan3z6f-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib'),
          PosixPath('/nix/store/w5sfwhsizs975i9v26mc8jd1y16w7i4z-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/13p48hi1bfgpwgbqqx3s6c0i126gvv96-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/sc1kz1fa31zm9qf4xdj5qvslv2j7x3b3-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/82p8xgcrb9qn01rabzh6a200yvh4kqhk-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/h79y2816ywa13l2wjp9iczkl7wpy93wk-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/g395hlxw374vpq07bv8kxww0n5qik42v-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/1lyz93i3n2hp9whal1pfspka314525f9-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/8hdcnp0qk9kkb429ygxh6fklc6j9xg2a-cups-2.4.6/lib'),
          PosixPath('/nix/store/ccrwazlrwckvic16mi64z75cppx0ll3h-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/wv9a8mxpzpjh4bghvd1v6hkf8dk1yrnn-librsvg-2.56.2-dev/lib'),
          PosixPath('/nix/store/a776j4gyqxignka9y0prnqf3scysk5k0-librsvg-2.56.2/lib'),
          PosixPath('/nix/store/f03dll3arwa0pzp4r5c93wxrrqjqx217-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/ihh5h6znyiyy7lmkkf9bj7k7gqwiq77b-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/bxic6j2whyg3z4h2x3xjyqgp7fl83bnp-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/kcp78dk7h5gcs7d4qss7rbz3skxhzdnn-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/hg0iba5aid4m3av3pqhj3xf93hza4d7g-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/qpq86jx9xjf60ak4ksnjgslcxmg2zd6v-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/mwy5l9wmldfd9fwi3hxx2n8i7xgam40y-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/s1a62r4vmyr8hfc1crfgslbghdkqm4h8-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/bdvb8hqlzfvd2l7hihck3v42xz6vg1y9-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/1x1q5sqa0ilbi8fz7aayk02pjy5g7jhh-gcc-12.3.0/lib'),
          PosixPath('/nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/3ipnrhk0qxdwxy2xdsyxsarcwfj5d40i-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/3hgsdgr8ssc2i3a4wz5arzz2lcy80mdw-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/4gb8dw99hmz1n84ribm5ra4lzbvyw45z-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/f4wz513bhxc3gb0qx8284hls3m211qaq-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/1rbndhp9h4ap0qj047l3x61klf7pam2f-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/3brpp1dwczyzlhx9ld1vmxqcbxnda3v8-nspr-4.35/lib'),
          PosixPath('/nix/store/qkwnpkky5kll0n51s7pbya4r68ylm2w2-nss-3.90-dev/lib'),
          PosixPath('/nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90/lib'),
          PosixPath('/nix/store/rc5ryhnsa8smyqgmjqxj6hv55shrl23s-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/8ca24c4bqz36lcg8a5mz8njy5dffwf3a-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/f2px1qpcxvwa2ri6jwdadhgbnp59fcyn-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/lx9246pvhv6snsqp7h348d8273fx26fh-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/z2sp5fpkzd65knb9ak45bl2q7cqfp4m2-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/0pw2hzr37sw46l5cadw4qb7aw3zxqlbn-attr-2.5.1/lib'),
          PosixPath('/nix/store/r94hyj3a2i5bb6j8i92bdszjiniz5q14-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/4lwsir6n5a54cdajh7idg6ib6d23ryyy-libcap-2.69/lib'),
          PosixPath('/nix/store/yxlfl30gcx0f3fcmq2jzcr8flpl1ifmd-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib'),
          PosixPath('/nix/store/a1lb2s5rd8azsfp8kizgc11mih1rl7b4-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/m9f9gjqdf405mk1icrwazi04adpfcpcz-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/ic68wvyi67gh4jrlzprmlc1w876a4zlz-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/f07n2dh25lisrk9yf3w8k8ljscgk0q3y-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/2wr7gi089kn7jsmk1lhzn2mq9q58i91a-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/97wscg8jvqd2y3g1xs9yksyd3aks1l4l-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/vv5sb2y4p037iqxisxh91ms1n56zj6g6-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/ika1ii13vx6pa2drjjf7hwhnk3al6k4z-mesa-23.1.3-dev/lib'),
          PosixPath('/nix/store/gafr216qwcxcjjibqlpkzv9icsw5n1ac-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/9bafzgxz67zv7mzcn2irxyid4p0bfmqm-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/nq4sswzl0k7xy3dhngk66i90fgh82dmf-mesa-23.1.3/lib')],
 'paths': [PosixPath('/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib'),
                          PosixPath('/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib')]}
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib
    libXext.so.6 -> found: /nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib:/nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib:/nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/code
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgio-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libnss3.so -> found: /nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90/lib
    libsmime3.so -> found: /nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90/lib
    libnspr4.so -> found: /nix/store/3brpp1dwczyzlhx9ld1vmxqcbxnda3v8-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib/lib
    libdrm.so.2 -> found: /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/ccrwazlrwckvic16mi64z75cppx0ll3h-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/bp1rz4mcz49c3kr92xf7j3r8crsgd5pl-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib
    libXcomposite.so.1 -> found: /nix/store/63108bkwhrz8n7kwl27qrx839nz92vgy-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/nv5y3ilfm98ic0i7qdhy01l0axlvnipd-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3/lib
    libgbm.so.1 -> found: /nix/store/nq4sswzl0k7xy3dhngk66i90fgh82dmf-mesa-23.1.3/lib
    libexpat.so.1 -> found: /nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib
    libxkbcommon.so.0 -> found: /nix/store/75chb8228pvmizwl1p3rjgm5kbwrmkd3-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/f4wz513bhxc3gb0qx8284hls3m211qaq-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib:/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib:/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib:/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib:/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode:/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib:/nix/store/7zwxjmzigbmddr74v1i3lr2xxqdwjh2d-nss-3.90/lib:/nix/store/3brpp1dwczyzlhx9ld1vmxqcbxnda3v8-nspr-4.35/lib:/nix/store/zfihhh057nj7grqy148bm1gxslxbkmln-at-spi2-core-2.48.3/lib:/nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib/lib:/nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib:/nix/store/ccrwazlrwckvic16mi64z75cppx0ll3h-gtk+3-3.24.38/lib:/nix/store/bp1rz4mcz49c3kr92xf7j3r8crsgd5pl-pango-1.50.14/lib:/nix/store/361la7kki1jhy1kbh226d4pxnapmklxw-cairo-1.16.0/lib:/nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib:/nix/store/63108bkwhrz8n7kwl27qrx839nz92vgy-libXcomposite-0.4.6/lib:/nix/store/nv5y3ilfm98ic0i7qdhy01l0axlvnipd-libXdamage-1.1.6/lib:/nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib:/nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1/lib:/nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3/lib:/nix/store/nq4sswzl0k7xy3dhngk66i90fgh82dmf-mesa-23.1.3/lib:/nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0/lib:/nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib:/nix/store/75chb8228pvmizwl1p3rjgm5kbwrmkd3-libxkbcommon-1.5.0/lib:/nix/store/f4wz513bhxc3gb0qx8284hls3m211qaq-alsa-lib-1.2.9/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib:/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib:/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib:/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib:/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib:/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib:/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib:/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib:/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib:/nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib:/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib:/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib:/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib:/nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib:/nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib:/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/ssrj10f0h67zh4dphf28hpnz0hdbx1z0-libsecret-0.20.5/lib:/nix/store/prf7zgzc9067aiw9qy583pfrrj1s65ah-glib-2.76.4/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib:/nix/store/zsxnilqs388xkrdr8i4bxi62d1bp07fn-libxkbfile-1.1.2/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib:/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib:/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib:/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib:/nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib:/nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib:/nix/store/i2q7hxf8pz4jy5255758msppdscqh6gi-fontconfig-2.14.2-lib/lib:/nix/store/b5fwqgzm5gp1gbcsdbaf34s77fj7sym9-libdbusmenu-glib-16.04.0/lib:/nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib:/nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/gm45faprqnafxbw3lafhppjakwd82iw0-vscode-1.80.2
```
