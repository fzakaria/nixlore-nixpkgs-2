From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.81.0 -> 1.81.1
Date: Fri, 11 Aug 2023 00:25:15 +0000
Message-ID: <248438.c1674082888@nixpkgs.nixlore.dev>
In-Reply-To: <248438@nixpkgs.nixlore.dev>
References: <248438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248438#issuecomment-1674082888
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/7ngg9bzlwz914wc1xjr4pdw6chqfz1zi-VSCode_1.81.1_linux-x64.tar.gz.drv
  /nix/store/gdr9214qpgwypxj6lrvzwpnzqlrgsw0k-code-url-handler.desktop.drv
  /nix/store/zfisd377vfzjgss1vdpyainacs4h3yf2-code.desktop.drv
  /nix/store/fbn9zi8jm6azj0lxl71cirl9w1s2faph-vscode-1.81.1.drv
these 224 paths will be fetched (83.65 MiB download, 431.37 MiB unpacked):
  /nix/store/qd8js1fx8r4y465kni2n0nbyzl6drj5f-alsa-lib-1.2.9
  /nix/store/0cc31xc2rdafrb45bf7895hb8y75xan6-alsa-lib-1.2.9-dev
  /nix/store/ibnh50xdsa9xn5nyi167b3bp1ckc3wyg-alsa-topology-conf-1.2.5.1
  /nix/store/lyl35ijrd0hg0q8j0f0l5ncsdc8k798k-alsa-ucm-conf-1.2.9
  /nix/store/f74p1dgcxnicwa1rd2cb8vj5x0v285sg-asar-3.2.0
  /nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3
  /nix/store/kd999zmnvar71m4m43zq702wbgd5wy3f-at-spi2-core-2.48.3-dev
  /nix/store/7zgdv44f3bibnc46hy0593w7bqadygl7-attr-2.5.1-bin
  /nix/store/zagwn3g7yiqh1frp71zvng95xpl1znds-attr-2.5.1-dev
  /nix/store/a38n5ifyigp0ihnfg72zaj8y1g3gxv1n-audit-3.1.1
  /nix/store/n5flzjv8ljmcclagr1np0wkz6f5dmwd7-auto-patchelf-hook
  /nix/store/6578s90prd5zr77xjv7a1awbk7xnk77v-avahi-0.8
  /nix/store/dc1ns4y2q8pw2lllq6h007qv6vxkcf35-binutils-wrapper-2.40
  /nix/store/h9x0pmqfh31z66mw9iz19cvra96zvpda-bzip2-1.0.8-dev
  /nix/store/mmzy648hv7642a75ach528a1ychjmbd4-cairo-1.16.0
  /nix/store/bcwzi01kx7zi61cfj7hqqiifzppjcrj1-cairo-1.16.0-dev
  /nix/store/bgn7wscgk8gghr8giglzj8f0id5nng8r-cryptsetup-2.6.1
  /nix/store/rxdd6nsrx5vbv7inw8qgcvy0r3qv8mfn-cups-2.4.6
  /nix/store/1nqi1xanpd1l0gmza2nia2xdla3fg7sf-cups-2.4.6-dev
  /nix/store/1p54jn98w5s74y818csmn9955p3f8q4y-cups-2.4.6-lib
  /nix/store/l9nfm9r1v963zzkahgrnldm514hng2d9-curl-8.2.1
  /nix/store/h81ndxw9nkc1qdlrkvg7d8c1ja108dyb-curl-8.2.1-bin
  /nix/store/90kmli0zlb6qwd36kzd307pmmrbhpb9c-curl-8.2.1-dev
  /nix/store/hp8ijfas9ijfnj7fsvq0swda0z8h4jv7-curl-8.2.1-man
  /nix/store/131arif9fm7xb5cvs91zz3zc25417swg-db-4.8.30
  /nix/store/ii4fccx7sb6wrlabl8rykdr61yfhjg5p-dbus-1.14.8
  /nix/store/w18b7hzh0a1024xy06a9r3z3kpljkils-dbus-1.14.8-dev
  /nix/store/0dsl1d89lq5ljq4xz49c06m2h8qaa53q-dbus-1.14.8-lib
  /nix/store/ysj1wc9q08gfrdk9ylncdx3r986vfqkj-dconf-0.40.0-lib
  /nix/store/cvazgrxd9pjynsrspcr94favx8qb2mhz-dejavu-fonts-minimal-2.37
  /nix/store/ack7asyxargq3hj0s6i1dj4ywlr3fl3m-desktop-file-utils-0.26
  /nix/store/fwgzs5393knxlkh03893jxcnm7h828iv-die-hook
  /nix/store/45k4v8iqxxdfl68ynfsdcvg7h4z5np92-dns-root-data-2019-01-11
  /nix/store/f9m7grqaf40hh3gzb49wqg36n803vwpm-elfutils-0.189
  /nix/store/nbgw85nq75m43nmnqc6ispi444a7xgrw-expand-response-params
  /nix/store/i73f5fy529fxldycmhdpza98gy744n22-expat-2.5.0-dev
  /nix/store/nwy8l30xnrip5a9d83isxy0a6ddbllbw-fontconfig-2.14.2
  /nix/store/prbsjl57p30mvkmqvkqyr0ss6il55cza-fontconfig-2.14.2-bin
  /nix/store/ad105rb0x0khyhwjly4cz07a9bm044m5-fontconfig-2.14.2-dev
  /nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib
  /nix/store/mrb32818q23q7b8pjvnq1fdrwdmmbkfy-freetype-2.13.1
  /nix/store/jk1y3hkn60dx1zxs372608b9cmky14dk-freetype-2.13.1-dev
  /nix/store/gh1r3jfqa3d82xc5klyh4hx3p68bhwg1-fribidi-1.0.13
  /nix/store/qi7jr4fz2jrrp1afz12q71ayi4pbdnf3-fribidi-1.0.13-dev
  /nix/store/13r8c07d3xhgkaqgvap0hyx2v5nq7jf2-gdk-pixbuf-2.42.10
  /nix/store/3rlvbsrlklgp6bab9g66smvm0cw2kz7j-gdk-pixbuf-2.42.10-dev
  /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4
  /nix/store/1vjlw2piyxqwgn630vl8a6bn8ah677gw-glib-2.76.4-bin
  /nix/store/hbh6ry74ghyhw9l7m54apqd5451npfi8-glib-2.76.4-dev
  /nix/store/mqqas5j1wqkzj87hs1g25i6cfmhpkrka-glibc-iconv-2.37
  /nix/store/4mkb67p6x2d5raj6m7xnpjq3vgj4zpwd-gmp-with-cxx-6.2.1
  /nix/store/cx0v8df5xdk9ixmn8hnkzj4g74764b3q-gmp-with-cxx-6.2.1-dev
  /nix/store/7fvw5db9dcisn7ji3vdr3r0jqry4hymv-gnupg-2.4.1
  /nix/store/3vasy5fas1p2rqcgy3v4lf4ls8z6gk2y-gnutls-3.8.0
  /nix/store/fv9g9r4575aljav3v6m8l0pgcidpk8kn-gobject-introspection-1.76.1
  /nix/store/bfcqi86wv3yyjfy4a48k2aqifvjnxd0d-graphite2-1.3.14
  /nix/store/alnxjvrk1cck5bsxd24mqk1cnldvxasg-graphite2-1.3.14-dev
  /nix/store/w15w7cn97rcnl4yahp864khqnsm72k0b-gsettings-desktop-schemas-44.0
  /nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38
  /nix/store/62rn59w6cw8wi57q5hyi9mi29vx0ffl7-gtk+3-3.24.38-dev
  /nix/store/hysm64xr80n6ykrlqrsqwbxv12ihn715-harfbuzz-7.3.0
  /nix/store/vc80l71hpi07g08cgm6fbpg110d0kx1k-harfbuzz-7.3.0-dev
  /nix/store/2jrq28kcw24s8sbjzkc0r5m43phdxzm2-hwdata-0.372
  /nix/store/pj2bms0x9k0yh547f4isfirpvr46di2i-icu4c-73.2
  /nix/store/111xkqxyjv4dqap3fj2d745idccgg1fh-icu4c-73.2-dev
  /nix/store/cv547536d84qybwzpjysv7b4kpmy6pap-iptables-1.8.9
  /nix/store/baa18qfd4cvpnczzsba1dpibidkplqza-iso-codes-4.15.0
  /nix/store/jpx1si4qycz5i87dn8v4m9f5lpya6lqm-json-c-0.16
  /nix/store/1i0qhvbx0b265liafhnzi57ylfs47nwq-json-glib-1.6.6
  /nix/store/nmzwgrsfip5ww9k98hzm6aqnghdflw65-libGL-1.6.0
  /nix/store/z9d4spvaa15fp7pcvjf1165arj6z5q2y-libGL-1.6.0-dev
  /nix/store/p1v83q4cg4dz9l407x9nlnhkgz2apms6-libICE-1.1.1
  /nix/store/78dgivll6xjz5p7l40qhwxk5wq2k3s1y-libICE-1.1.1-dev
  /nix/store/06m9q4d7vsgvkv56lqsgnfnxcmmpjgj5-libSM-1.2.4
  /nix/store/37qlv2z6ki400idvjzyss111a5h8s5fs-libSM-1.2.4-dev
  /nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6
  /nix/store/scaaq1iv32x2mz0ab3ff9cyv59y8f2p0-libX11-1.8.6-dev
  /nix/store/81crz17ih5y188f0r30w5cbcagjgf7l0-libXScrnSaver-1.2.4
  /nix/store/1ik2g8bqxij22khrswbwcadqgk5qb28w-libXau-1.0.11
  /nix/store/namnjgljlqybp0nabxlzx2bdps5fkfji-libXau-1.0.11-dev
  /nix/store/zi9rg9a4vjqky3gia3ck9421bs88cf6z-libXcomposite-0.4.6
  /nix/store/ybrqqdnvydg7p8l36is07j578mi0fiz2-libXcomposite-0.4.6-dev
  /nix/store/jh4jv0v6pxjdh7zcrg4vqg0j1c19vwmh-libXcursor-1.2.1
  /nix/store/sl8x06hw25v3dbp5fqb3pmgqg1fgp823-libXcursor-1.2.1-dev
  /nix/store/yyar0v0qlwbnlvjhh1vssp5bnf649nhm-libXdamage-1.1.6
  /nix/store/y6bh9pj9ikjbzfc6b1m9gfkkhqzsv1br-libXdamage-1.1.6-dev
  /nix/store/3hsiak72xfg3x643644xmg3riid0ldlp-libXdmcp-1.1.4
  /nix/store/hz2cw1szf2xmy8lcryz685qi50l58pz3-libXext-1.3.5
  /nix/store/xzpxsms5yfs618cj3nd6x3ny3vrzfq1z-libXext-1.3.5-dev
  /nix/store/qcyayd6skll6143jwsxraq1yy25jcikx-libXfixes-6.0.1
  /nix/store/mrlh27cvw22gm8303zqbfa2v56gnsvl9-libXfixes-6.0.1-dev
  /nix/store/n2hrckp1g2vjmdrp3g1j69zmv59m13dx-libXft-2.3.8
  /nix/store/x2hf5cmx9dpm891sqrmxlbaqqcdwrcl8-libXft-2.3.8-dev
  /nix/store/04p7x1xhrc6hiws0gwpnvhyls5dq9hsz-libXi-1.8.1
  /nix/store/hxkavrs6v9yqwdznr8y52ijg8a5ygyh8-libXi-1.8.1-dev
  /nix/store/caz1n4jn97ygm9ja6ymbmmg55vmx1nvc-libXinerama-1.1.5
  /nix/store/acksc2c3vw2pmfp13a3rgzwxirqwya3w-libXinerama-1.1.5-dev
  /nix/store/y9amcxznwjajhp8m01qdq9bd8vq6i76v-libXrandr-1.5.3
  /nix/store/8s94icbdilxaxh40021kqcqh4g4cf0z5-libXrandr-1.5.3-dev
  /nix/store/2yn2dy4c7a2rsjrc5s7anllwi7c29760-libXrender-0.9.11
  /nix/store/av55iyiaqj6a0mq790blwlqrvsjnwb7q-libXrender-0.9.11-dev
  /nix/store/ny6j15w7ibhrym60dhqgik475137fwsk-libXtst-1.2.4
  /nix/store/jp1gws2r3lvhsrv2milpan972m0gz51w-libXxf86vm-1.1.5
  /nix/store/jlnp0ky19as8fainy55i69j1ybm4ai9f-libXxf86vm-1.1.5-dev
  /nix/store/zi91pkym8vgbhn7nxih2lvlsrzvh1fcz-libapparmor-3.1.6
  /nix/store/94zg655kndqz2qdw94g6zz0yyrkbrcib-libargon2-20190702
  /nix/store/30jabbg0yn86fjgn8mqrga1xrcfbkmly-libassuan-2.5.6
  /nix/store/43h8vdd8g4vyh3rivrjwmm6l6705a0jm-libbpf-1.2.2
  /nix/store/2w4pn1ky0800wvydciyzshylm2zlyrbq-libcap-2.69
  /nix/store/vmpqdwwxrkcfjy838iqji41cfsk4zxr8-libcap-2.69-dev
  /nix/store/80vrfplgps0jb2bvmhc9xzzjb7lmhjgk-libcap-ng-0.8.3
  /nix/store/3sxgzdyssvmiqjzdj7hzx5b5znvm79i2-libcbor-unstable-2023-01-29
  /nix/store/a21s3xlqvr08y560rcx9xh7zlggs9lyp-libdaemon-0.14
  /nix/store/zks0a3xxb27nmg56paqhxk6k4mk2g5cw-libdatrie-2019-12-20-lib
  /nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0
  /nix/store/wn6g3172bnyrpj5xjpxzs3724ws8ky04-libdeflate-1.18
  /nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115
  /nix/store/6x921q9hbzdm2k52dha3zkpnp7ffqgjr-libdrm-2.4.115-bin
  /nix/store/ckcjycfs84qacy132iszjacka14ag9cb-libdrm-2.4.115-dev
  /nix/store/6asa875111lg4prkfmbkazwk2i5qvabb-libelf-0.8.13
  /nix/store/nyf39jfay1izmf1x2wkzmqkda5zx09ch-libepoxy-1.5.10
  /nix/store/fmxsnlr7ldpfsnv5nrlj6g8wqfr2arjd-libevent-2.1.12
  /nix/store/4vi196dbxv7pwkq4ksb6fnlmkh8vrzws-libffi-3.4.4-dev
  /nix/store/aa7yyhbgs95zikjlm26gxckwhvvnjf6n-libfido2-1.13.0
  /nix/store/nglndag1zm1af90s6ab172zpa44bd24i-libgcrypt-1.10.2
  /nix/store/i1wjf5x2jdzbyxyqrywgbzbdcsvaljv2-libglvnd-1.6.0
  /nix/store/4fdkhkbfwks8vjawgcnr364mw333kps9-libglvnd-1.6.0-dev
  /nix/store/vcchv1mm397wi4cx2g1dk0793d7a77pn-libgpg-error-1.47
  /nix/store/djkdbs9zwswwdggciis8ihkcq31qc69l-libgpg-error-1.47-dev
  /nix/store/apxprd9vm5zsr6aw5ljwcj3w4cb6cidf-libjpeg-turbo-2.1.5.1
  /nix/store/mhprfmnn2ghv1hbfb8zwdbsa3cwpg1cy-libjpeg-turbo-2.1.5.1-bin
  /nix/store/wamwsqala0kfmr25z8dvqill5l000lw6-libjpeg-turbo-2.1.5.1-dev
  /nix/store/phiadxh9d1k82n4rcphm2v0g4a8im1cw-libkrb5-1.20.1
  /nix/store/cb4xwryp51fmqgms040qwsf2as6j2z75-libkrb5-1.20.1-dev
  /nix/store/bfkx7ahd547frcrr1vfmrd5kcfmgyrnh-libmicrohttpd-0.9.71
  /nix/store/1nsydja7c6r72bgdr8bwlcpil3g5zhr2-libmnl-1.0.5
  /nix/store/pim43zaaas02wgkq3k1591mzwjdpldiz-libnetfilter_conntrack-1.0.9
  /nix/store/crzj35hdw1kpbpnf229bjij4iz01d11y-libnfnetlink-1.0.2
  /nix/store/mq6qx2ks05mappdi2n1p1dmr9hvpgw5i-libnftnl-1.2.6
  /nix/store/6lidhsk4q589bv1i4ma56d6vxciy1cbr-libnl-3.7.0
  /nix/store/y1fvmyp16hswg6ijgvk2jbdkkdfbn0qn-libnotify-0.8.2
  /nix/store/ay55hhcxlflisa9m108smrrq03fhva6c-libnotify-0.8.2-dev
  /nix/store/bs01dxy54i1zjrgw8g56lxlf17lw8lr5-libpaper-1.1.28
  /nix/store/xkwd78zrxvgkkjxgnmwmyca4xiv7qp3v-libpcap-1.10.4
  /nix/store/qbd4avam8s7mhjnabf2dwh0xsc7wqa3l-libpciaccess-0.17
  /nix/store/mppz0yhlnna153fmw03hd4r364mq07z6-libpng-apng-1.6.39
  /nix/store/yqw1fr7fsvnc7axg4p1n3gsp58558b88-libpng-apng-1.6.39-dev
  /nix/store/pa809548ncw3s823fnw7cc153xdmsaib-libpsl-0.21.2
  /nix/store/qqnisb5h8iz75vmmhz9lgf32fqscyswz-librsvg-2.56.3
  /nix/store/xzmdvcwh3a6pjf59p94gvdy3si0pgc74-librsvg-2.56.3-dev
  /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5
  /nix/store/pc6wj4f4l9alifamgpmpcz6dfmmhcixp-libsecret-0.20.5-dev
  /nix/store/b4rjpcf3gkdh0mlx9kclrrbw37yxsdb2-libselinux-3.3
  /nix/store/mn71gwm89xyi3gwanxjxi4lki1mmvsxq-libsoup-2.74.3
  /nix/store/fknfd730yx37n7hxgdvyq0my8wrf8wik-libsoup-3.4.2
  /nix/store/nwbw237sdy6b47i6iymmq3rlls5aa67d-libssh2-1.11.0
  /nix/store/fgndcc6gkr5s4qmwdh9rxsigjr6drbyj-libssh2-1.11.0-dev
  /nix/store/i5lc7q6snsg1cbs4fqhn3kna2wvsp16q-libtasn1-4.19.0
  /nix/store/pbgggi1xlblgwhdshqawqklj7wiknycs-libthai-0.1.29
  /nix/store/4rrv86z7lbgz594cyda3g5487k0ka0al-libtiff-4.5.1
  /nix/store/5252428a86xfx8lgw8vyl7zni2qbrwbg-libtiff-4.5.1-bin
  /nix/store/p2dg5a63yjyk0xbaf19bi6119ad81hsz-libtiff-4.5.1-dev
  /nix/store/gzqsr25ywmyr6wiiix7wdz0i7gqm1vjw-libusb-1.0.26
  /nix/store/5kpyslkfkd7s5bnk0bb2fky4zk9c5ql0-libuv-1.46.0
  /nix/store/x3him7q33ldshzbl1j4dcxvh4gl41yzc-libuv-1.46.0-dev
  /nix/store/g93jp1k5j47zxqjnd1h0a8aixhiczz28-libxcb-1.15
  /nix/store/wxyhg8rdabgki2j2inw0k45ndqk5h1c0-libxcb-1.15-dev
  /nix/store/ikcs0s1r0qm4rhy58qsih474q1ah6b5g-libxkbcommon-1.5.0
  /nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2
  /nix/store/h0xy563xh2f75v5ybxjc7awilxjw2lrk-libxkbfile-1.1.2-dev
  /nix/store/6wxyydv172rrpbbv9vds1nllbnb9dw8b-libxshmfence-1.3.2
  /nix/store/x4z8n4l4107h6dx6920034p3ypdcxaki-libxshmfence-1.3.2-dev
  /nix/store/k1lvsb3vyw2ijk9naamnay5nwc4mibda-linux-pam-1.5.2
  /nix/store/8swbm38ps1sn05qwbrd0bx031s92m4ax-lvm2-2.03.21-lib
  /nix/store/560mkdnnyw49bcxmvq4qa7l08mjp7nl3-make-shell-wrapper-hook
  /nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4
  /nix/store/cmrb81hdhx43x8f0ajwyzxqsfildarw6-mesa-23.1.4-dev
  /nix/store/biv44wax96sm8a9afmimkwv7drlwd25v-mirrors-list
  /nix/store/abscckd748k47bwy3mib15yjnapf76l8-nettle-3.9.1
  /nix/store/b0pkr1ll0pipw89fmn1yfiw1irahbbb3-nghttp2-1.54.0
  /nix/store/1lrdi3h3g1vnqz33xpfs6ali2rpdq3br-nghttp2-1.54.0-dev
  /nix/store/s2ws8nx4q6iqk2iq1d4y5if7fh36v6m9-nghttp2-1.54.0-lib
  /nix/store/6kf3vdyjx4xmr15qyx7702ffl1rd9x10-nodejs-18.17.1
  /nix/store/2gzf0qa09yrndryj1ggfdig777cpbdqh-npth-1.6
  /nix/store/5jrnzkg39q8jrjj7qnkqijs4ixqda8d2-nspr-4.35
  /nix/store/faliizl0ch40bs3zxl8ar5ii64k9128g-nspr-4.35-dev
  /nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90
  /nix/store/msdn3pij04bm6kl556lgkzl38vp24azf-nss-3.90-dev
  /nix/store/dlkxldznhszfix1i80v7v0n24l1x21mn-openssl-3.0.9
  /nix/store/22f6d83pzp88pyny5r0isb1cy875gs2q-openssl-3.0.9-bin
  /nix/store/bx9k4rf62xf43flkhr53ylpkw5493ynx-openssl-3.0.9-dev
  /nix/store/x6h8izi7m2rb2fjj9npkx0brb0anzp2g-p11-kit-0.25.0
  /nix/store/ah31a45w9n6r45idnrxg24gy0pkm5r0f-pango-1.50.14
  /nix/store/ld4n5gxkwbz1n59ccki90ykbn9dn4d8w-pango-1.50.14-bin
  /nix/store/k22nbvcr6man2nifp7ii5n7hmllb5az3-pango-1.50.14-dev
  /nix/store/cxrk14zkaypp0qi307wryg9ljs62byxv-pcre-8.45
  /nix/store/jxbdvqf4rvj4syng7r01i2nqpqlc75jr-pcsclite-1.9.5
  /nix/store/qqg0k2xkdh6ygzc08zgc0izl4hn4mrnw-pixman-0.42.2
  /nix/store/5g9dlhicz8mz88zpv2wzfp0y5xgrrdnc-publicsuffix-list-unstable-2023-02-16
  /nix/store/ylww4zvagfsm888bgwipkficmfh52b45-python3-3.10.12-env
  /nix/store/lmc6a7qn7m7pr5q8nxm3y37xa03csi2x-python3.10-pyelftools-0.29
  /nix/store/78k87x9vgfg50bqmlapw6y4z074js5s0-ripgrep-13.0.0
  /nix/store/ymcln55n92xm25sk2pipqbcp5xghwc3j-shadow-4.13
  /nix/store/g0427b2l58hij6yg50k262z8bmczghvy-shared-mime-info-2.2
  /nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6
  /nix/store/ccrfl8y56wdzn099s74027rxwll7dxfd-systemd-253.6-dev
  /nix/store/ss5xysx03y7n294yw1nyxx85k3zmhkf9-tcb-1.2
  /nix/store/4clwzz6qhdvv5ah355plgnfbwzqzqcwn-tpm2-tss-4.0.1
  /nix/store/602yyxf6ykjpaj130xs2c34bi6mr1nwq-tracker-3.5.3
  /nix/store/pp79bzhny6ds9an5sjj9pd34v9cn50lz-unbound-1.17.1-lib
  /nix/store/vxaq3m53dgy3rdq69hp5fcqryd8z0w9m-unzip-6.0
  /nix/store/vf50njzm4lpmbvcqb6657h2mg2yjv6lw-util-linux-minimal-2.39
  /nix/store/l87kby812cw49559pyxcfzm403z8halr-util-linux-minimal-2.39-bin
  /nix/store/5v8qzy1b44pyh7lhg0girlp7k45bfn9m-util-linux-minimal-2.39-dev
  /nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0
  /nix/store/h0djwmkw22giykgc0xhp3qy0hc2j390s-wayland-1.22.0-bin
  /nix/store/39k79ii00msn7xsd8zmz0ly212ds4bsl-wayland-1.22.0-dev
  /nix/store/9683l4qqq4gdf9lapkkmsc9swpdl9cz8-wayland-protocols-1.32
  /nix/store/i6q0qlk6djkv179qyb3jm9010niwl4ld-wrap-gapps-hook
  /nix/store/l03znrhp8yv1vw6lp98sn3w72lkyxix7-xcb-util-0.4.1
  /nix/store/h6m9mllhc4hgw9745ydcl4iw9mm4il6b-xcb-util-0.4.1-dev
  /nix/store/y9yyq747v0rjnv7855w5a4w7jsf8lz39-xkeyboard-config-2.39
  /nix/store/w9y2f6zpnscjw8shgmf8ipqpmcknady9-xorgproto-2023.2
  /nix/store/wnpjbnd7mdcs72b5q7daj2549ndrjh6h-xz-5.4.3-dev
copying path '/nix/store/cvazgrxd9pjynsrspcr94favx8qb2mhz-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/w15w7cn97rcnl4yahp864khqnsm72k0b-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vf50njzm4lpmbvcqb6657h2mg2yjv6lw-util-linux-minimal-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/9683l4qqq4gdf9lapkkmsc9swpdl9cz8-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/fwgzs5393knxlkh03893jxcnm7h828iv-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/45k4v8iqxxdfl68ynfsdcvg7h4z5np92-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/a38n5ifyigp0ihnfg72zaj8y1g3gxv1n-audit-3.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/baa18qfd4cvpnczzsba1dpibidkplqza-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i73f5fy529fxldycmhdpza98gy744n22-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ibnh50xdsa9xn5nyi167b3bp1ckc3wyg-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/78k87x9vgfg50bqmlapw6y4z074js5s0-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lyl35ijrd0hg0q8j0f0l5ncsdc8k798k-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/w9y2f6zpnscjw8shgmf8ipqpmcknady9-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h9x0pmqfh31z66mw9iz19cvra96zvpda-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vxaq3m53dgy3rdq69hp5fcqryd8z0w9m-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7zgdv44f3bibnc46hy0593w7bqadygl7-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/131arif9fm7xb5cvs91zz3zc25417swg-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/f9m7grqaf40hh3gzb49wqg36n803vwpm-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/hp8ijfas9ijfnj7fsvq0swda0z8h4jv7-curl-8.2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/nbgw85nq75m43nmnqc6ispi444a7xgrw-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/nwy8l30xnrip5a9d83isxy0a6ddbllbw-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gh1r3jfqa3d82xc5klyh4hx3p68bhwg1-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/mqqas5j1wqkzj87hs1g25i6cfmhpkrka-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/zagwn3g7yiqh1frp71zvng95xpl1znds-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4mkb67p6x2d5raj6m7xnpjq3vgj4zpwd-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bfcqi86wv3yyjfy4a48k2aqifvjnxd0d-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/qd8js1fx8r4y465kni2n0nbyzl6drj5f-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/2jrq28kcw24s8sbjzkc0r5m43phdxzm2-hwdata-0.372' from 'https://cache.nixos.org'...
copying path '/nix/store/pj2bms0x9k0yh547f4isfirpvr46di2i-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jpx1si4qycz5i87dn8v4m9f5lpya6lqm-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/p1v83q4cg4dz9l407x9nlnhkgz2apms6-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1ik2g8bqxij22khrswbwcadqgk5qb28w-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/dc1ns4y2q8pw2lllq6h007qv6vxkcf35-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/qi7jr4fz2jrrp1afz12q71ayi4pbdnf3-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3hsiak72xfg3x643644xmg3riid0ldlp-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/94zg655kndqz2qdw94g6zz0yyrkbrcib-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/zi91pkym8vgbhn7nxih2lvlsrzvh1fcz-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/alnxjvrk1cck5bsxd24mqk1cnldvxasg-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2w4pn1ky0800wvydciyzshylm2zlyrbq-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/cx0v8df5xdk9ixmn8hnkzj4g74764b3q-gmp-with-cxx-6.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/namnjgljlqybp0nabxlzx2bdps5fkfji-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/78dgivll6xjz5p7l40qhwxk5wq2k3s1y-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0cc31xc2rdafrb45bf7895hb8y75xan6-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/06m9q4d7vsgvkv56lqsgnfnxcmmpjgj5-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/80vrfplgps0jb2bvmhc9xzzjb7lmhjgk-libcap-ng-0.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/43h8vdd8g4vyh3rivrjwmm6l6705a0jm-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3sxgzdyssvmiqjzdj7hzx5b5znvm79i2-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/a21s3xlqvr08y560rcx9xh7zlggs9lyp-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/zks0a3xxb27nmg56paqhxk6k4mk2g5cw-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wn6g3172bnyrpj5xjpxzs3724ws8ky04-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/6asa875111lg4prkfmbkazwk2i5qvabb-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/fmxsnlr7ldpfsnv5nrlj6g8wqfr2arjd-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/4vi196dbxv7pwkq4ksb6fnlmkh8vrzws-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vcchv1mm397wi4cx2g1dk0793d7a77pn-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/37qlv2z6ki400idvjzyss111a5h8s5fs-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/apxprd9vm5zsr6aw5ljwcj3w4cb6cidf-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vmpqdwwxrkcfjy838iqji41cfsk4zxr8-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1nsydja7c6r72bgdr8bwlcpil3g5zhr2-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/phiadxh9d1k82n4rcphm2v0g4a8im1cw-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/crzj35hdw1kpbpnf229bjij4iz01d11y-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6lidhsk4q589bv1i4ma56d6vxciy1cbr-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bs01dxy54i1zjrgw8g56lxlf17lw8lr5-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/qbd4avam8s7mhjnabf2dwh0xsc7wqa3l-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/5kpyslkfkd7s5bnk0bb2fky4zk9c5ql0-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mppz0yhlnna153fmw03hd4r364mq07z6-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/gzqsr25ywmyr6wiiix7wdz0i7gqm1vjw-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/pim43zaaas02wgkq3k1591mzwjdpldiz-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/i5lc7q6snsg1cbs4fqhn3kna2wvsp16q-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/pbgggi1xlblgwhdshqawqklj7wiknycs-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/mq6qx2ks05mappdi2n1p1dmr9hvpgw5i-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/g93jp1k5j47zxqjnd1h0a8aixhiczz28-libxcb-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/8swbm38ps1sn05qwbrd0bx031s92m4ax-lvm2-2.03.21-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/k1lvsb3vyw2ijk9naamnay5nwc4mibda-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/560mkdnnyw49bcxmvq4qa7l08mjp7nl3-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/6wxyydv172rrpbbv9vds1nllbnb9dw8b-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/x3him7q33ldshzbl1j4dcxvh4gl41yzc-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yqw1fr7fsvnc7axg4p1n3gsp58558b88-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mrb32818q23q7b8pjvnq1fdrwdmmbkfy-freetype-2.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/x4z8n4l4107h6dx6920034p3ypdcxaki-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/biv44wax96sm8a9afmimkwv7drlwd25v-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/s2ws8nx4q6iqk2iq1d4y5if7fh36v6m9-nghttp2-1.54.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bgn7wscgk8gghr8giglzj8f0id5nng8r-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/abscckd748k47bwy3mib15yjnapf76l8-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/30jabbg0yn86fjgn8mqrga1xrcfbkmly-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6x921q9hbzdm2k52dha3zkpnp7ffqgjr-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/b0pkr1ll0pipw89fmn1yfiw1irahbbb3-nghttp2-1.54.0' from 'https://cache.nixos.org'...
copying path '/nix/store/djkdbs9zwswwdggciis8ihkcq31qc69l-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nglndag1zm1af90s6ab172zpa44bd24i-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2gzf0qa09yrndryj1ggfdig777cpbdqh-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5jrnzkg39q8jrjj7qnkqijs4ixqda8d2-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/xkwd78zrxvgkkjxgnmwmyca4xiv7qp3v-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/mhprfmnn2ghv1hbfb8zwdbsa3cwpg1cy-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ckcjycfs84qacy132iszjacka14ag9cb-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4rrv86z7lbgz594cyda3g5487k0ka0al-libtiff-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dlkxldznhszfix1i80v7v0n24l1x21mn-openssl-3.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/x6h8izi7m2rb2fjj9npkx0brb0anzp2g-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1lrdi3h3g1vnqz33xpfs6ali2rpdq3br-nghttp2-1.54.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cxrk14zkaypp0qi307wryg9ljs62byxv-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/wamwsqala0kfmr25z8dvqill5l000lw6-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/faliizl0ch40bs3zxl8ar5ii64k9128g-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5252428a86xfx8lgw8vyl7zni2qbrwbg-libtiff-4.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wxyhg8rdabgki2j2inw0k45ndqk5h1c0-libxcb-1.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/cv547536d84qybwzpjysv7b4kpmy6pap-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/jxbdvqf4rvj4syng7r01i2nqpqlc75jr-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/aa7yyhbgs95zikjlm26gxckwhvvnjf6n-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qqg0k2xkdh6ygzc08zgc0izl4hn4mrnw-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jk1y3hkn60dx1zxs372608b9cmky14dk-freetype-2.13.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5g9dlhicz8mz88zpv2wzfp0y5xgrrdnc-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/lmc6a7qn7m7pr5q8nxm3y37xa03csi2x-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/ss5xysx03y7n294yw1nyxx85k3zmhkf9-tcb-1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cb4xwryp51fmqgms040qwsf2as6j2z75-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pa809548ncw3s823fnw7cc153xdmsaib-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7fvw5db9dcisn7ji3vdr3r0jqry4hymv-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ymcln55n92xm25sk2pipqbcp5xghwc3j-shadow-4.13' from 'https://cache.nixos.org'...
copying path '/nix/store/h0djwmkw22giykgc0xhp3qy0hc2j390s-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/b4rjpcf3gkdh0mlx9kclrrbw37yxsdb2-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/pp79bzhny6ds9an5sjj9pd34v9cn50lz-unbound-1.17.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4clwzz6qhdvv5ah355plgnfbwzqzqcwn-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/39k79ii00msn7xsd8zmz0ly212ds4bsl-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/prbsjl57p30mvkmqvkqyr0ss6il55cza-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/l03znrhp8yv1vw6lp98sn3w72lkyxix7-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ad105rb0x0khyhwjly4cz07a9bm044m5-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y9yyq747v0rjnv7855w5a4w7jsf8lz39-xkeyboard-config-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/wnpjbnd7mdcs72b5q7daj2549ndrjh6h-xz-5.4.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h6m9mllhc4hgw9745ydcl4iw9mm4il6b-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p2dg5a63yjyk0xbaf19bi6119ad81hsz-libtiff-4.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ylww4zvagfsm888bgwipkficmfh52b45-python3-3.10.12-env' from 'https://cache.nixos.org'...
copying path '/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4' from 'https://cache.nixos.org'...
copying path '/nix/store/scaaq1iv32x2mz0ab3ff9cyv59y8f2p0-libX11-1.8.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zi9rg9a4vjqky3gia3ck9421bs88cf6z-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2yn2dy4c7a2rsjrc5s7anllwi7c29760-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/n5flzjv8ljmcclagr1np0wkz6f5dmwd7-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/0dsl1d89lq5ljq4xz49c06m2h8qaa53q-dbus-1.14.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hz2cw1szf2xmy8lcryz685qi50l58pz3-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qcyayd6skll6143jwsxraq1yy25jcikx-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/3vasy5fas1p2rqcgy3v4lf4ls8z6gk2y-gnutls-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/111xkqxyjv4dqap3fj2d745idccgg1fh-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/22f6d83pzp88pyny5r0isb1cy875gs2q-openssl-3.0.9-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nwbw237sdy6b47i6iymmq3rlls5aa67d-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l87kby812cw49559pyxcfzm403z8halr-util-linux-minimal-2.39-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mrlh27cvw22gm8303zqbfa2v56gnsvl9-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jh4jv0v6pxjdh7zcrg4vqg0j1c19vwmh-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yyar0v0qlwbnlvjhh1vssp5bnf649nhm-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/n2hrckp1g2vjmdrp3g1j69zmv59m13dx-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/xzpxsms5yfs618cj3nd6x3ny3vrzfq1z-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/04p7x1xhrc6hiws0gwpnvhyls5dq9hsz-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y9amcxznwjajhp8m01qdq9bd8vq6i76v-libXrandr-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/81crz17ih5y188f0r30w5cbcagjgf7l0-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/caz1n4jn97ygm9ja6ymbmmg55vmx1nvc-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/av55iyiaqj6a0mq790blwlqrvsjnwb7q-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ii4fccx7sb6wrlabl8rykdr61yfhjg5p-dbus-1.14.8' from 'https://cache.nixos.org'...
copying path '/nix/store/x2hf5cmx9dpm891sqrmxlbaqqcdwrcl8-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ny6j15w7ibhrym60dhqgik475137fwsk-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/jp1gws2r3lvhsrv2milpan972m0gz51w-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ybrqqdnvydg7p8l36is07j578mi0fiz2-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sl8x06hw25v3dbp5fqb3pmgqg1fgp823-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l9nfm9r1v963zzkahgrnldm514hng2d9-curl-8.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hxkavrs6v9yqwdznr8y52ijg8a5ygyh8-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y6bh9pj9ikjbzfc6b1m9gfkkhqzsv1br-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/acksc2c3vw2pmfp13a3rgzwxirqwya3w-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8s94icbdilxaxh40021kqcqh4g4cf0z5-libXrandr-1.5.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w18b7hzh0a1024xy06a9r3z3kpljkils-dbus-1.14.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i1wjf5x2jdzbyxyqrywgbzbdcsvaljv2-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h0xy563xh2f75v5ybxjc7awilxjw2lrk-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jlnp0ky19as8fainy55i69j1ybm4ai9f-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bx9k4rf62xf43flkhr53ylpkw5493ynx-openssl-3.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ikcs0s1r0qm4rhy58qsih474q1ah6b5g-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cmrb81hdhx43x8f0ajwyzxqsfildarw6-mesa-23.1.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h81ndxw9nkc1qdlrkvg7d8c1ja108dyb-curl-8.2.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4fdkhkbfwks8vjawgcnr364mw333kps9-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nmzwgrsfip5ww9k98hzm6aqnghdflw65-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fgndcc6gkr5s4qmwdh9rxsigjr6drbyj-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bfkx7ahd547frcrr1vfmrd5kcfmgyrnh-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/msdn3pij04bm6kl556lgkzl38vp24azf-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nyf39jfay1izmf1x2wkzmqkda5zx09ch-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6' from 'https://cache.nixos.org'...
copying path '/nix/store/90kmli0zlb6qwd36kzd307pmmrbhpb9c-curl-8.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6kf3vdyjx4xmr15qyx7702ffl1rd9x10-nodejs-18.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/z9d4spvaa15fp7pcvjf1165arj6z5q2y-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5v8qzy1b44pyh7lhg0girlp7k45bfn9m-util-linux-minimal-2.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6578s90prd5zr77xjv7a1awbk7xnk77v-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ysj1wc9q08gfrdk9ylncdx3r986vfqkj-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ack7asyxargq3hj0s6i1dj4ywlr3fl3m-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/1vjlw2piyxqwgn630vl8a6bn8ah677gw-glib-2.76.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/mn71gwm89xyi3gwanxjxi4lki1mmvsxq-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fknfd730yx37n7hxgdvyq0my8wrf8wik-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1i0qhvbx0b265liafhnzi57ylfs47nwq-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/hysm64xr80n6ykrlqrsqwbxv12ihn715-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/13r8c07d3xhgkaqgvap0hyx2v5nq7jf2-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/mmzy648hv7642a75ach528a1ychjmbd4-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g0427b2l58hij6yg50k262z8bmczghvy-shared-mime-info-2.2' from 'https://cache.nixos.org'...
building '/nix/store/7ngg9bzlwz914wc1xjr4pdw6chqfz1zi-VSCode_1.81.1_linux-x64.tar.gz.drv'...
copying path '/nix/store/hbh6ry74ghyhw9l7m54apqd5451npfi8-glib-2.76.4-dev' from 'https://cache.nixos.org'...
building '/nix/store/gdr9214qpgwypxj6lrvzwpnzqlrgsw0k-code-url-handler.desktop.drv'...
copying path '/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
/nix/store/xk2vcc7m1cj2hl4rwc10pn9i3399i9in-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
building '/nix/store/zfisd377vfzjgss1vdpyainacs4h3yf2-code.desktop.drv'...
copying path '/nix/store/fv9g9r4575aljav3v6m8l0pgcidpk8kn-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1p54jn98w5s74y818csmn9955p3f8q4y-cups-2.4.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y1fvmyp16hswg6ijgvk2jbdkkdfbn0qn-libnotify-0.8.2' from 'https://cache.nixos.org'...
/nix/store/5yjj72m330qcc3v4wvw21n0p44qfjcs2-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/ah31a45w9n6r45idnrxg24gy0pkm5r0f-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/vc80l71hpi07g08cgm6fbpg110d0kx1k-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.81.1/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/ccrfl8y56wdzn099s74027rxwll7dxfd-systemd-253.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...
100   134  100   134    0     0   1510      0 --:--:-- --:--:-- --:--:--  1505
copying path '/nix/store/pc6wj4f4l9alifamgpmpcz6dfmmhcixp-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bcwzi01kx7zi61cfj7hqqiifzppjcrj1-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3rlvbsrlklgp6bab9g66smvm0cw2kz7j-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
100  122M  100  122M    0     0   170M      0 --:--:-- --:--:-- --:--:--  170M
copying path '/nix/store/602yyxf6ykjpaj130xs2c34bi6mr1nwq-tracker-3.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ld4n5gxkwbz1n59ccki90ykbn9dn4d8w-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kd999zmnvar71m4m43zq702wbgd5wy3f-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rxdd6nsrx5vbv7inw8qgcvy0r3qv8mfn-cups-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qqnisb5h8iz75vmmhz9lgf32fqscyswz-librsvg-2.56.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ay55hhcxlflisa9m108smrrq03fhva6c-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f74p1dgcxnicwa1rd2cb8vj5x0v285sg-asar-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k22nbvcr6man2nifp7ii5n7hmllb5az3-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/1nqi1xanpd1l0gmza2nia2xdla3fg7sf-cups-2.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xzmdvcwh3a6pjf59p94gvdy3si0pgc74-librsvg-2.56.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/62rn59w6cw8wi57q5hyi9mi29vx0ffl7-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i6q0qlk6djkv179qyb3jm9010niwl4ld-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/fbn9zi8jm6azj0lxl71cirl9w1s2faph-vscode-1.81.1.drv'...
unpacking sources
unpacking source archive /nix/store/p7ya3zcyddfkmdrh5jg756b34iav5gf2-VSCode_1.81.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1691619534 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libEGL.so
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/chrome-sandbox
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libffmpeg.so
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/code
shrinking /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libvulkan.so.1
checking for references to /build/ in /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1...
patching script interpreter paths in /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/sh"
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/vxaq3m53dgy3rdq69hp5fcqryd8z0w9m-unzip-6.0/lib'),
          PosixPath('/nix/store/n5flzjv8ljmcclagr1np0wkz6f5dmwd7-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/dc1ns4y2q8pw2lllq6h007qv6vxkcf35-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/f74p1dgcxnicwa1rd2cb8vj5x0v285sg-asar-3.2.0/lib'),
          PosixPath('/nix/store/i6q0qlk6djkv179qyb3jm9010niwl4ld-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/560mkdnnyw49bcxmvq4qa7l08mjp7nl3-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/fwgzs5393knxlkh03893jxcnm7h828iv-die-hook/lib'),
          PosixPath('/nix/store/62rn59w6cw8wi57q5hyi9mi29vx0ffl7-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/kd999zmnvar71m4m43zq702wbgd5wy3f-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/w18b7hzh0a1024xy06a9r3z3kpljkils-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/i73f5fy529fxldycmhdpza98gy744n22-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/cnlf5ww1hgqhynq1g2f73k4ahbdpav7v-expat-2.5.0/lib'),
          PosixPath('/nix/store/0dsl1d89lq5ljq4xz49c06m2h8qaa53q-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/ii4fccx7sb6wrlabl8rykdr61yfhjg5p-dbus-1.14.8/lib'),
          PosixPath('/nix/store/hbh6ry74ghyhw9l7m54apqd5451npfi8-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/7bwry6g9vkvdx1hgw7swx4l2l3i53rfl-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/p9a2nhhpa2dwyw1sy5gr4482ddqmwpkx-zlib-1.2.13/lib'),
          PosixPath('/nix/store/4vi196dbxv7pwkq4ksb6fnlmkh8vrzws-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/bg6dzgvw2wpg61v8a7f0x6fkm31k26hh-libffi-3.4.4/lib'),
          PosixPath('/nix/store/a8fh4wbjd8d58vxlj1scy4mwr89dpqya-gettext-0.21.1/lib'),
          PosixPath('/nix/store/mqqas5j1wqkzj87hs1g25i6cfmhpkrka-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/1vjlw2piyxqwgn630vl8a6bn8ah677gw-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib'),
          PosixPath('/nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/bcwzi01kx7zi61cfj7hqqiifzppjcrj1-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/ad105rb0x0khyhwjly4cz07a9bm044m5-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/jk1y3hkn60dx1zxs372608b9cmky14dk-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/h9x0pmqfh31z66mw9iz19cvra96zvpda-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/rmq1rwjfgl1vm1v7v9axzr6n3jh8kjvn-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/nqr0hwhybhx7jz6lz1xhazl4d9fvf03c-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/ls78wyln4wp0m22sfwbfx1yy2yr1g3gz-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/4ddvwxgddvx7dyrnggyhhvrpch5sv21i-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/pn7sd2q1hi8029axk8ymdgyyb0dkcqzs-brotli-1.0.9/lib'),
          PosixPath('/nix/store/yqw1fr7fsvnc7axg4p1n3gsp58558b88-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/mppz0yhlnna153fmw03hd4r364mq07z6-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/mrb32818q23q7b8pjvnq1fdrwdmmbkfy-freetype-2.13.1/lib'),
          PosixPath('/nix/store/prbsjl57p30mvkmqvkqyr0ss6il55cza-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/qqg0k2xkdh6ygzc08zgc0izl4hn4mrnw-pixman-0.42.2/lib'),
          PosixPath('/nix/store/xzpxsms5yfs618cj3nd6x3ny3vrzfq1z-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/w9y2f6zpnscjw8shgmf8ipqpmcknady9-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/namnjgljlqybp0nabxlzx2bdps5fkfji-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/1ik2g8bqxij22khrswbwcadqgk5qb28w-libXau-1.0.11/lib'),
          PosixPath('/nix/store/hz2cw1szf2xmy8lcryz685qi50l58pz3-libXext-1.3.5/lib'),
          PosixPath('/nix/store/av55iyiaqj6a0mq790blwlqrvsjnwb7q-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/scaaq1iv32x2mz0ab3ff9cyv59y8f2p0-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/wxyhg8rdabgki2j2inw0k45ndqk5h1c0-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/g93jp1k5j47zxqjnd1h0a8aixhiczz28-libxcb-1.15/lib'),
          PosixPath('/nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib'),
          PosixPath('/nix/store/2yn2dy4c7a2rsjrc5s7anllwi7c29760-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/h6m9mllhc4hgw9745ydcl4iw9mm4il6b-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/l03znrhp8yv1vw6lp98sn3w72lkyxix7-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/z9d4spvaa15fp7pcvjf1165arj6z5q2y-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/nmzwgrsfip5ww9k98hzm6aqnghdflw65-libGL-1.6.0/lib'),
          PosixPath('/nix/store/i1wjf5x2jdzbyxyqrywgbzbdcsvaljv2-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/4fdkhkbfwks8vjawgcnr364mw333kps9-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/mmzy648hv7642a75ach528a1ychjmbd4-cairo-1.16.0/lib'),
          PosixPath('/nix/store/qi7jr4fz2jrrp1afz12q71ayi4pbdnf3-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/gh1r3jfqa3d82xc5klyh4hx3p68bhwg1-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/3rlvbsrlklgp6bab9g66smvm0cw2kz7j-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/p2dg5a63yjyk0xbaf19bi6119ad81hsz-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/wn6g3172bnyrpj5xjpxzs3724ws8ky04-libdeflate-1.18/lib'),
          PosixPath('/nix/store/wamwsqala0kfmr25z8dvqill5l000lw6-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/mhprfmnn2ghv1hbfb8zwdbsa3cwpg1cy-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/apxprd9vm5zsr6aw5ljwcj3w4cb6cidf-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/wnpjbnd7mdcs72b5q7daj2549ndrjh6h-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/75rkp4a0dh6qnad033l1q75sv51awydd-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/zrhgwwrdipfmjy3kawr0sf93y2f0x0qs-xz-5.4.3/lib'),
          PosixPath('/nix/store/5252428a86xfx8lgw8vyl7zni2qbrwbg-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/4rrv86z7lbgz594cyda3g5487k0ka0al-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/13r8c07d3xhgkaqgvap0hyx2v5nq7jf2-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/w15w7cn97rcnl4yahp864khqnsm72k0b-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/78dgivll6xjz5p7l40qhwxk5wq2k3s1y-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/p1v83q4cg4dz9l407x9nlnhkgz2apms6-libICE-1.1.1/lib'),
          PosixPath('/nix/store/37qlv2z6ki400idvjzyss111a5h8s5fs-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/06m9q4d7vsgvkv56lqsgnfnxcmmpjgj5-libSM-1.2.4/lib'),
          PosixPath('/nix/store/ybrqqdnvydg7p8l36is07j578mi0fiz2-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/mrlh27cvw22gm8303zqbfa2v56gnsvl9-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/qcyayd6skll6143jwsxraq1yy25jcikx-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/zi9rg9a4vjqky3gia3ck9421bs88cf6z-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/sl8x06hw25v3dbp5fqb3pmgqg1fgp823-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/jh4jv0v6pxjdh7zcrg4vqg0j1c19vwmh-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/y6bh9pj9ikjbzfc6b1m9gfkkhqzsv1br-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/yyar0v0qlwbnlvjhh1vssp5bnf649nhm-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/hxkavrs6v9yqwdznr8y52ijg8a5ygyh8-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/04p7x1xhrc6hiws0gwpnvhyls5dq9hsz-libXi-1.8.1/lib'),
          PosixPath('/nix/store/8s94icbdilxaxh40021kqcqh4g4cf0z5-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/y9amcxznwjajhp8m01qdq9bd8vq6i76v-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/k22nbvcr6man2nifp7ii5n7hmllb5az3-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/vc80l71hpi07g08cgm6fbpg110d0kx1k-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/alnxjvrk1cck5bsxd24mqk1cnldvxasg-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/bfcqi86wv3yyjfy4a48k2aqifvjnxd0d-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/hysm64xr80n6ykrlqrsqwbxv12ihn715-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/x2hf5cmx9dpm891sqrmxlbaqqcdwrcl8-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/n2hrckp1g2vjmdrp3g1j69zmv59m13dx-libXft-2.3.8/lib'),
          PosixPath('/nix/store/ld4n5gxkwbz1n59ccki90ykbn9dn4d8w-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/ah31a45w9n6r45idnrxg24gy0pkm5r0f-pango-1.50.14/lib'),
          PosixPath('/nix/store/39k79ii00msn7xsd8zmz0ly212ds4bsl-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/h0djwmkw22giykgc0xhp3qy0hc2j390s-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib'),
          PosixPath('/nix/store/9683l4qqq4gdf9lapkkmsc9swpdl9cz8-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/acksc2c3vw2pmfp13a3rgzwxirqwya3w-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/caz1n4jn97ygm9ja6ymbmmg55vmx1nvc-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/1nqi1xanpd1l0gmza2nia2xdla3fg7sf-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/cx0v8df5xdk9ixmn8hnkzj4g74764b3q-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/4mkb67p6x2d5raj6m7xnpjq3vgj4zpwd-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/1p54jn98w5s74y818csmn9955p3f8q4y-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/rxdd6nsrx5vbv7inw8qgcvy0r3qv8mfn-cups-2.4.6/lib'),
          PosixPath('/nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/xzmdvcwh3a6pjf59p94gvdy3si0pgc74-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/qqnisb5h8iz75vmmhz9lgf32fqscyswz-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/j1q06cyrmmlwr3kkbqlwd06z03zchh8b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/61wxc2pclh4dcjyrj54ya1mhggdm3acy-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/fph1fsvaji6q5laynrd4rvhmnfrb8gr3-strip.sh/lib'),
          PosixPath('/nix/store/ygi2qf01dyx5015lqlqshrdh9gqijkxa-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/h43yhgahcwif4vnlz3909wpchg1k8zml-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/ysj1wc9q08gfrdk9ylncdx3r986vfqkj-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/pc6wj4f4l9alifamgpmpcz6dfmmhcixp-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/81crz17ih5y188f0r30w5cbcagjgf7l0-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/x4z8n4l4107h6dx6920034p3ypdcxaki-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/6wxyydv172rrpbbv9vds1nllbnb9dw8b-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/lr3n0flcbzb17v1sagig0py587kr5a8v-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/yxpdhv0vv17gkg0xxsliimals3ldvbq3-gcc-12.3.0/lib'),
          PosixPath('/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/djkdbs9zwswwdggciis8ihkcq31qc69l-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/vcchv1mm397wi4cx2g1dk0793d7a77pn-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/0cc31xc2rdafrb45bf7895hb8y75xan6-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/qd8js1fx8r4y465kni2n0nbyzl6drj5f-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/faliizl0ch40bs3zxl8ar5ii64k9128g-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/5jrnzkg39q8jrjj7qnkqijs4ixqda8d2-nspr-4.35/lib'),
          PosixPath('/nix/store/msdn3pij04bm6kl556lgkzl38vp24azf-nss-3.90-dev/lib'),
          PosixPath('/nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90/lib'),
          PosixPath('/nix/store/ny6j15w7ibhrym60dhqgik475137fwsk-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/h0xy563xh2f75v5ybxjc7awilxjw2lrk-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/vmpqdwwxrkcfjy838iqji41cfsk4zxr8-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/zagwn3g7yiqh1frp71zvng95xpl1znds-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/7zgdv44f3bibnc46hy0593w7bqadygl7-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/d0v43l0kfszyiq8ln9mgizg3yyp63p81-attr-2.5.1/lib'),
          PosixPath('/nix/store/d729a24im9pcbz5hmdvvri4brwqby8kk-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/2w4pn1ky0800wvydciyzshylm2zlyrbq-libcap-2.69/lib'),
          PosixPath('/nix/store/ccrfl8y56wdzn099s74027rxwll7dxfd-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib'),
          PosixPath('/nix/store/ay55hhcxlflisa9m108smrrq03fhva6c-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/y1fvmyp16hswg6ijgvk2jbdkkdfbn0qn-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/5v8qzy1b44pyh7lhg0girlp7k45bfn9m-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/l87kby812cw49559pyxcfzm403z8halr-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/8ax7zm438ch0zz2awcwmkpw72jg39vkz-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/ckcjycfs84qacy132iszjacka14ag9cb-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/6x921q9hbzdm2k52dha3zkpnp7ffqgjr-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/cmrb81hdhx43x8f0ajwyzxqsfildarw6-mesa-23.1.4-dev/lib'),
          PosixPath('/nix/store/jlnp0ky19as8fainy55i69j1ybm4ai9f-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/jp1gws2r3lvhsrv2milpan972m0gz51w-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4/lib'),
          PosixPath('/nix/store/vxaq3m53dgy3rdq69hp5fcqryd8z0w9m-unzip-6.0/lib'),
          PosixPath('/nix/store/n5flzjv8ljmcclagr1np0wkz6f5dmwd7-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/dc1ns4y2q8pw2lllq6h007qv6vxkcf35-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/f74p1dgcxnicwa1rd2cb8vj5x0v285sg-asar-3.2.0/lib'),
          PosixPath('/nix/store/i6q0qlk6djkv179qyb3jm9010niwl4ld-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/560mkdnnyw49bcxmvq4qa7l08mjp7nl3-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/fwgzs5393knxlkh03893jxcnm7h828iv-die-hook/lib'),
          PosixPath('/nix/store/62rn59w6cw8wi57q5hyi9mi29vx0ffl7-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/kd999zmnvar71m4m43zq702wbgd5wy3f-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/w18b7hzh0a1024xy06a9r3z3kpljkils-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/i73f5fy529fxldycmhdpza98gy744n22-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/cnlf5ww1hgqhynq1g2f73k4ahbdpav7v-expat-2.5.0/lib'),
          PosixPath('/nix/store/0dsl1d89lq5ljq4xz49c06m2h8qaa53q-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/ii4fccx7sb6wrlabl8rykdr61yfhjg5p-dbus-1.14.8/lib'),
          PosixPath('/nix/store/hbh6ry74ghyhw9l7m54apqd5451npfi8-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/7bwry6g9vkvdx1hgw7swx4l2l3i53rfl-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/p9a2nhhpa2dwyw1sy5gr4482ddqmwpkx-zlib-1.2.13/lib'),
          PosixPath('/nix/store/4vi196dbxv7pwkq4ksb6fnlmkh8vrzws-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/bg6dzgvw2wpg61v8a7f0x6fkm31k26hh-libffi-3.4.4/lib'),
          PosixPath('/nix/store/a8fh4wbjd8d58vxlj1scy4mwr89dpqya-gettext-0.21.1/lib'),
          PosixPath('/nix/store/mqqas5j1wqkzj87hs1g25i6cfmhpkrka-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/1vjlw2piyxqwgn630vl8a6bn8ah677gw-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib'),
          PosixPath('/nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/bcwzi01kx7zi61cfj7hqqiifzppjcrj1-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/ad105rb0x0khyhwjly4cz07a9bm044m5-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/jk1y3hkn60dx1zxs372608b9cmky14dk-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/h9x0pmqfh31z66mw9iz19cvra96zvpda-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/rmq1rwjfgl1vm1v7v9axzr6n3jh8kjvn-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/nqr0hwhybhx7jz6lz1xhazl4d9fvf03c-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/ls78wyln4wp0m22sfwbfx1yy2yr1g3gz-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/4ddvwxgddvx7dyrnggyhhvrpch5sv21i-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/pn7sd2q1hi8029axk8ymdgyyb0dkcqzs-brotli-1.0.9/lib'),
          PosixPath('/nix/store/yqw1fr7fsvnc7axg4p1n3gsp58558b88-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/mppz0yhlnna153fmw03hd4r364mq07z6-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/mrb32818q23q7b8pjvnq1fdrwdmmbkfy-freetype-2.13.1/lib'),
          PosixPath('/nix/store/prbsjl57p30mvkmqvkqyr0ss6il55cza-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/qqg0k2xkdh6ygzc08zgc0izl4hn4mrnw-pixman-0.42.2/lib'),
          PosixPath('/nix/store/xzpxsms5yfs618cj3nd6x3ny3vrzfq1z-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/w9y2f6zpnscjw8shgmf8ipqpmcknady9-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/namnjgljlqybp0nabxlzx2bdps5fkfji-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/1ik2g8bqxij22khrswbwcadqgk5qb28w-libXau-1.0.11/lib'),
          PosixPath('/nix/store/hz2cw1szf2xmy8lcryz685qi50l58pz3-libXext-1.3.5/lib'),
          PosixPath('/nix/store/av55iyiaqj6a0mq790blwlqrvsjnwb7q-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/scaaq1iv32x2mz0ab3ff9cyv59y8f2p0-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/wxyhg8rdabgki2j2inw0k45ndqk5h1c0-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/g93jp1k5j47zxqjnd1h0a8aixhiczz28-libxcb-1.15/lib'),
          PosixPath('/nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib'),
          PosixPath('/nix/store/2yn2dy4c7a2rsjrc5s7anllwi7c29760-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/h6m9mllhc4hgw9745ydcl4iw9mm4il6b-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/l03znrhp8yv1vw6lp98sn3w72lkyxix7-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/z9d4spvaa15fp7pcvjf1165arj6z5q2y-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/nmzwgrsfip5ww9k98hzm6aqnghdflw65-libGL-1.6.0/lib'),
          PosixPath('/nix/store/i1wjf5x2jdzbyxyqrywgbzbdcsvaljv2-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/4fdkhkbfwks8vjawgcnr364mw333kps9-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/mmzy648hv7642a75ach528a1ychjmbd4-cairo-1.16.0/lib'),
          PosixPath('/nix/store/qi7jr4fz2jrrp1afz12q71ayi4pbdnf3-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/gh1r3jfqa3d82xc5klyh4hx3p68bhwg1-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/3rlvbsrlklgp6bab9g66smvm0cw2kz7j-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/p2dg5a63yjyk0xbaf19bi6119ad81hsz-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/wn6g3172bnyrpj5xjpxzs3724ws8ky04-libdeflate-1.18/lib'),
          PosixPath('/nix/store/wamwsqala0kfmr25z8dvqill5l000lw6-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/mhprfmnn2ghv1hbfb8zwdbsa3cwpg1cy-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/apxprd9vm5zsr6aw5ljwcj3w4cb6cidf-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/wnpjbnd7mdcs72b5q7daj2549ndrjh6h-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/75rkp4a0dh6qnad033l1q75sv51awydd-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/zrhgwwrdipfmjy3kawr0sf93y2f0x0qs-xz-5.4.3/lib'),
          PosixPath('/nix/store/5252428a86xfx8lgw8vyl7zni2qbrwbg-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/4rrv86z7lbgz594cyda3g5487k0ka0al-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/13r8c07d3xhgkaqgvap0hyx2v5nq7jf2-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/w15w7cn97rcnl4yahp864khqnsm72k0b-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/78dgivll6xjz5p7l40qhwxk5wq2k3s1y-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/p1v83q4cg4dz9l407x9nlnhkgz2apms6-libICE-1.1.1/lib'),
          PosixPath('/nix/store/37qlv2z6ki400idvjzyss111a5h8s5fs-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/06m9q4d7vsgvkv56lqsgnfnxcmmpjgj5-libSM-1.2.4/lib'),
          PosixPath('/nix/store/ybrqqdnvydg7p8l36is07j578mi0fiz2-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/mrlh27cvw22gm8303zqbfa2v56gnsvl9-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/qcyayd6skll6143jwsxraq1yy25jcikx-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/zi9rg9a4vjqky3gia3ck9421bs88cf6z-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/sl8x06hw25v3dbp5fqb3pmgqg1fgp823-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/jh4jv0v6pxjdh7zcrg4vqg0j1c19vwmh-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/y6bh9pj9ikjbzfc6b1m9gfkkhqzsv1br-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/yyar0v0qlwbnlvjhh1vssp5bnf649nhm-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/hxkavrs6v9yqwdznr8y52ijg8a5ygyh8-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/04p7x1xhrc6hiws0gwpnvhyls5dq9hsz-libXi-1.8.1/lib'),
          PosixPath('/nix/store/8s94icbdilxaxh40021kqcqh4g4cf0z5-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/y9amcxznwjajhp8m01qdq9bd8vq6i76v-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/k22nbvcr6man2nifp7ii5n7hmllb5az3-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/vc80l71hpi07g08cgm6fbpg110d0kx1k-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/alnxjvrk1cck5bsxd24mqk1cnldvxasg-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/bfcqi86wv3yyjfy4a48k2aqifvjnxd0d-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/hysm64xr80n6ykrlqrsqwbxv12ihn715-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/x2hf5cmx9dpm891sqrmxlbaqqcdwrcl8-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/n2hrckp1g2vjmdrp3g1j69zmv59m13dx-libXft-2.3.8/lib'),
          PosixPath('/nix/store/ld4n5gxkwbz1n59ccki90ykbn9dn4d8w-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/ah31a45w9n6r45idnrxg24gy0pkm5r0f-pango-1.50.14/lib'),
          PosixPath('/nix/store/39k79ii00msn7xsd8zmz0ly212ds4bsl-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/h0djwmkw22giykgc0xhp3qy0hc2j390s-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib'),
          PosixPath('/nix/store/9683l4qqq4gdf9lapkkmsc9swpdl9cz8-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/acksc2c3vw2pmfp13a3rgzwxirqwya3w-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/caz1n4jn97ygm9ja6ymbmmg55vmx1nvc-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/1nqi1xanpd1l0gmza2nia2xdla3fg7sf-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/cx0v8df5xdk9ixmn8hnkzj4g74764b3q-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/4mkb67p6x2d5raj6m7xnpjq3vgj4zpwd-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/1p54jn98w5s74y818csmn9955p3f8q4y-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/rxdd6nsrx5vbv7inw8qgcvy0r3qv8mfn-cups-2.4.6/lib'),
          PosixPath('/nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/xzmdvcwh3a6pjf59p94gvdy3si0pgc74-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/qqnisb5h8iz75vmmhz9lgf32fqscyswz-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/j1q06cyrmmlwr3kkbqlwd06z03zchh8b-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/61wxc2pclh4dcjyrj54ya1mhggdm3acy-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/fph1fsvaji6q5laynrd4rvhmnfrb8gr3-strip.sh/lib'),
          PosixPath('/nix/store/ygi2qf01dyx5015lqlqshrdh9gqijkxa-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/h43yhgahcwif4vnlz3909wpchg1k8zml-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/ysj1wc9q08gfrdk9ylncdx3r986vfqkj-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/pc6wj4f4l9alifamgpmpcz6dfmmhcixp-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/81crz17ih5y188f0r30w5cbcagjgf7l0-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/x4z8n4l4107h6dx6920034p3ypdcxaki-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/6wxyydv172rrpbbv9vds1nllbnb9dw8b-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/lr3n0flcbzb17v1sagig0py587kr5a8v-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/yxpdhv0vv17gkg0xxsliimals3ldvbq3-gcc-12.3.0/lib'),
          PosixPath('/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/djkdbs9zwswwdggciis8ihkcq31qc69l-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/vcchv1mm397wi4cx2g1dk0793d7a77pn-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/0cc31xc2rdafrb45bf7895hb8y75xan6-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/qd8js1fx8r4y465kni2n0nbyzl6drj5f-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/faliizl0ch40bs3zxl8ar5ii64k9128g-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/5jrnzkg39q8jrjj7qnkqijs4ixqda8d2-nspr-4.35/lib'),
          PosixPath('/nix/store/msdn3pij04bm6kl556lgkzl38vp24azf-nss-3.90-dev/lib'),
          PosixPath('/nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90/lib'),
          PosixPath('/nix/store/ny6j15w7ibhrym60dhqgik475137fwsk-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/h0xy563xh2f75v5ybxjc7awilxjw2lrk-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/vmpqdwwxrkcfjy838iqji41cfsk4zxr8-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/zagwn3g7yiqh1frp71zvng95xpl1znds-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/7zgdv44f3bibnc46hy0593w7bqadygl7-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/d0v43l0kfszyiq8ln9mgizg3yyp63p81-attr-2.5.1/lib'),
          PosixPath('/nix/store/d729a24im9pcbz5hmdvvri4brwqby8kk-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/2w4pn1ky0800wvydciyzshylm2zlyrbq-libcap-2.69/lib'),
          PosixPath('/nix/store/ccrfl8y56wdzn099s74027rxwll7dxfd-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib'),
          PosixPath('/nix/store/ay55hhcxlflisa9m108smrrq03fhva6c-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/y1fvmyp16hswg6ijgvk2jbdkkdfbn0qn-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/5v8qzy1b44pyh7lhg0girlp7k45bfn9m-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/l87kby812cw49559pyxcfzm403z8halr-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/8ax7zm438ch0zz2awcwmkpw72jg39vkz-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/ckcjycfs84qacy132iszjacka14ag9cb-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/6x921q9hbzdm2k52dha3zkpnp7ffqgjr-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/cmrb81hdhx43x8f0ajwyzxqsfildarw6-mesa-23.1.4-dev/lib'),
          PosixPath('/nix/store/jlnp0ky19as8fainy55i69j1ybm4ai9f-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/jp1gws2r3lvhsrv2milpan972m0gz51w-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4/lib')],
 'paths': [PosixPath('/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib'),
                          PosixPath('/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib')]}
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib:/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib:/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib:/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib:/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib:/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib:/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/code
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/code
    libffmpeg.so -> found: /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgio-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libnss3.so -> found: /nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90/lib
    libsmime3.so -> found: /nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90/lib
    libnspr4.so -> found: /nix/store/5jrnzkg39q8jrjj7qnkqijs4ixqda8d2-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/0dsl1d89lq5ljq4xz49c06m2h8qaa53q-dbus-1.14.8-lib/lib
    libdrm.so.2 -> found: /nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/ah31a45w9n6r45idnrxg24gy0pkm5r0f-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/mmzy648hv7642a75ach528a1ychjmbd4-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib
    libXcomposite.so.1 -> found: /nix/store/zi9rg9a4vjqky3gia3ck9421bs88cf6z-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/yyar0v0qlwbnlvjhh1vssp5bnf649nhm-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/hz2cw1szf2xmy8lcryz685qi50l58pz3-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/qcyayd6skll6143jwsxraq1yy25jcikx-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/y9amcxznwjajhp8m01qdq9bd8vq6i76v-libXrandr-1.5.3/lib
    libgbm.so.1 -> found: /nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4/lib
    libexpat.so.1 -> found: /nix/store/cnlf5ww1hgqhynq1g2f73k4ahbdpav7v-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/g93jp1k5j47zxqjnd1h0a8aixhiczz28-libxcb-1.15/lib
    libxkbcommon.so.0 -> found: /nix/store/ikcs0s1r0qm4rhy58qsih474q1ah6b5g-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/qd8js1fx8r4y465kni2n0nbyzl6drj5f-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib:/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib:/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib:/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib:/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode:/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib:/nix/store/dlqai2l8phhxxrkr2fydh5r1f0azf7h1-nss-3.90/lib:/nix/store/5jrnzkg39q8jrjj7qnkqijs4ixqda8d2-nspr-4.35/lib:/nix/store/sal68rv7jr1jiicvaxgc5zsjdgz6bk2n-at-spi2-core-2.48.3/lib:/nix/store/0dsl1d89lq5ljq4xz49c06m2h8qaa53q-dbus-1.14.8-lib/lib:/nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115/lib:/nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38/lib:/nix/store/ah31a45w9n6r45idnrxg24gy0pkm5r0f-pango-1.50.14/lib:/nix/store/mmzy648hv7642a75ach528a1ychjmbd4-cairo-1.16.0/lib:/nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib:/nix/store/zi9rg9a4vjqky3gia3ck9421bs88cf6z-libXcomposite-0.4.6/lib:/nix/store/yyar0v0qlwbnlvjhh1vssp5bnf649nhm-libXdamage-1.1.6/lib:/nix/store/hz2cw1szf2xmy8lcryz685qi50l58pz3-libXext-1.3.5/lib:/nix/store/qcyayd6skll6143jwsxraq1yy25jcikx-libXfixes-6.0.1/lib:/nix/store/y9amcxznwjajhp8m01qdq9bd8vq6i76v-libXrandr-1.5.3/lib:/nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4/lib:/nix/store/cnlf5ww1hgqhynq1g2f73k4ahbdpav7v-expat-2.5.0/lib:/nix/store/g93jp1k5j47zxqjnd1h0a8aixhiczz28-libxcb-1.15/lib:/nix/store/ikcs0s1r0qm4rhy58qsih474q1ah6b5g-libxkbcommon-1.5.0/lib:/nix/store/qd8js1fx8r4y465kni2n0nbyzl6drj5f-alsa-lib-1.2.9/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/p9a2nhhpa2dwyw1sy5gr4482ddqmwpkx-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib:/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib:/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib:/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib:/nix/store/p9a2nhhpa2dwyw1sy5gr4482ddqmwpkx-zlib-1.2.13/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib:/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib:/nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib:/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib:/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/p9a2nhhpa2dwyw1sy5gr4482ddqmwpkx-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/pm4gxdsl1jjn3yr063si78b6636vvda7-systemd-253.6/lib:/nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib:/nix/store/gqs4x84mmcwq3h94zhkm45iljx4w2p7i-libdbusmenu-glib-16.04.0/lib:/nix/store/r2s9kgxr38ypw4yvy4h4sxfc2iv1k6ws-wayland-1.22.0/lib:/nix/store/p9a2nhhpa2dwyw1sy5gr4482ddqmwpkx-zlib-1.2.13/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib:/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/k3w1agqdhvqpzzia68vkjwj71qdz93jw-libX11-1.8.6/lib:/nix/store/f3zzkivd6lrhrlb44gkaazip0zjwnlys-libxkbfile-1.1.2/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/942cs5j6hwkk0zpw5gkk01armj9bh2z1-libkrb5-1.20.1/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib:/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/vkrgdbaycvm8yz6b9amnd2h54y3mc975-libsecret-0.20.5/lib:/nix/store/5gs8a87g7dfy1pgylzc7bgri68fd8a66-glib-2.76.4/lib:/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/kk739hil45iccjsf9hghys4fwxq4qak2-vscode-1.81.1
```
