From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.82.2 -> 1.82.3
Date: Tue, 03 Oct 2023 00:30:10 +0000
Message-ID: <258693.c1743971914@nixpkgs.nixlore.dev>
In-Reply-To: <258693@nixpkgs.nixlore.dev>
References: <258693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258693#issuecomment-1743971914
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/768g3xvmrhgb39sai0j0plqpkd1y7pw5-VSCode_1.82.3_linux-x64.tar.gz.drv
  /nix/store/r5wl6hnks4lj5zz48gcf74gaihisxxn2-code.desktop.drv
  /nix/store/yb0kw5wy3c3n4f9f0kja9xabffjbyy42-code-url-handler.desktop.drv
  /nix/store/0qmwjw3cpzcfyp7b1k2q3m05lsijipys-vscode-1.82.3.drv
these 226 paths will be fetched (98.32 MiB download, 560.82 MiB unpacked):
  /nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9
  /nix/store/ln7lz8h88536yy5fp45n7ifrqhbs76ij-alsa-lib-1.2.9-dev
  /nix/store/h1r15w9yanhfchdr0csdi2fwyj4nsnlj-alsa-topology-conf-1.2.5.1
  /nix/store/600277w21qqmlx9xd7r49f2ya1vi0vfb-alsa-ucm-conf-1.2.9
  /nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3
  /nix/store/0wvwyxs38vmkxdnrz5g5na14rldzsdlj-at-spi2-core-2.48.3-dev
  /nix/store/6q8hxvdlmkpg1i0rr167b99cs1bmgxbg-attr-2.5.1-bin
  /nix/store/3l3iv4iyizj3kqnl8rcfpm33s5rjgl0i-attr-2.5.1-dev
  /nix/store/01pp7hvrp22myfsgwlbfdkcb8j5fs5gj-audit-3.1.2
  /nix/store/cllimvyblam7j04d0llfqcb71z3073kh-auto-patchelf-hook
  /nix/store/g6m6pbi3zr7abxb36mshw0mn4w0sry97-avahi-0.8
  /nix/store/jcjxfkwypgx5w559vqc1z8pnkvr530g3-binutils-wrapper-2.40
  /nix/store/cmaxl02iqlr3rfzp3mg1iks0bg5zlhij-bzip2-1.0.8-dev
  /nix/store/chwjj41lm8mbl2vzpkhs1vfan5bs9y92-cairo-1.16.0
  /nix/store/17kkirn4f1lxq9n85vhf20rx8znldl08-cairo-1.16.0-dev
  /nix/store/g1xcykh1rdnzag5lk244az8hr7ddxvh3-cryptsetup-2.6.1
  /nix/store/n0l6y1j8xiky4ikb1a912ayh57vsccyc-cups-2.4.6
  /nix/store/688irgw7zpf6iq4fx88bqib0zyhwbm63-cups-2.4.6-dev
  /nix/store/j1lq65xv867d29krzbjlms7zimm9qhid-cups-2.4.6-lib
  /nix/store/b220yw87bc1arami0fyv1y9yh3cqya5r-curl-8.3.0
  /nix/store/6iaryjzilbp8093c91aryb4ffddy9js3-curl-8.3.0-bin
  /nix/store/jspwkkl74pilj802cm3r6vaf1dazqd5c-curl-8.3.0-dev
  /nix/store/fb1z39126yc4ilgh14mx66lxv2sp58w0-curl-8.3.0-man
  /nix/store/mlhib3c2ra8bj36vhxmwqhyxph8a8sgf-db-4.8.30
  /nix/store/phgwf74mmw8hi39cf1kjw81yfgsbsfjx-dbus-1.14.8
  /nix/store/cmx88a7pb119dqgrckilpm9ia6b6v15f-dbus-1.14.8-dev
  /nix/store/vibsf4y15zanng0vq0y578wy8lq1iga2-dbus-1.14.8-lib
  /nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib
  /nix/store/19hwypiqrlq50sp5sp16nmh9zm5lf85h-dejavu-fonts-minimal-2.37
  /nix/store/avzxqn42bgpkkf1cv5ngg25gjfx1jk7y-desktop-file-utils-0.26
  /nix/store/kl52lgz6v6zd5ym57r3m45h6vpn3w9sc-die-hook
  /nix/store/gz2lpz41529pdwx157dmwxk0gj94z0d2-dns-root-data-2019-01-11
  /nix/store/3cgac8kwrg0awz7g3pr2xzkk7k1bv5a1-electron-asar-3.2.4
  /nix/store/458kqya5y1vxi9l4g26alfj5kwdm5si1-elfutils-0.189
  /nix/store/9cjqs6ng6favcnqjb8ihzlpd2c8aw391-expand-response-params
  /nix/store/li74qrdz1gw8i8khwyyqav625rvxgid4-expat-2.5.0-dev
  /nix/store/g9aa7rnkwwsg79zsjn1a1hx5sspb9pn3-fontconfig-2.14.2
  /nix/store/fyh56cf6jvvmwqfkl3dpjhxxdv8dppf5-fontconfig-2.14.2-bin
  /nix/store/wrdhsa98f9ciifq4z84vxl3ia79ibmak-fontconfig-2.14.2-dev
  /nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib
  /nix/store/qkpd5prdrc6dnqy0wpcqznr83hzn07pi-freetype-2.13.1
  /nix/store/49zlp67x0mig24ry9ilpmvvqlhihkn8s-freetype-2.13.1-dev
  /nix/store/mv4yqk7cnrjq31fnvgnmb3a6hha3zl85-fribidi-1.0.13
  /nix/store/7dgidqx8k3svc9himx4xdk1jzc2jn90m-fribidi-1.0.13-dev
  /nix/store/gz865vffhvi3zcnswm9k6jnzg2ar948k-gdk-pixbuf-2.42.10
  /nix/store/kks10biryw8ap9q56iiw6mqp9l7jfg4r-gdk-pixbuf-2.42.10-dev
  /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4
  /nix/store/wjgc9ngj49a2wn74hdjdv6fkhk4ik3r3-glib-2.76.4-bin
  /nix/store/f716sk6ysnygz5nyj2x99s28f4zczc8a-glib-2.76.4-dev
  /nix/store/km60vvxwdbfnfx522xcmisg4knz43hyr-glibc-iconv-2.37
  /nix/store/qmfxliqa7drz0vamnr475jw5l5j01plx-gmp-with-cxx-6.3.0
  /nix/store/8n240jfdmsb3lnc2qa2vb9dwk638j1lp-gmp-with-cxx-6.3.0-dev
  /nix/store/w1n2fcbcqzhiniwd38wk3186pm7977z7-gnupg-2.4.1
  /nix/store/n8djskg2xmycn678iy01wrp1v2824z3r-gnutls-3.8.1
  /nix/store/6s8d670v4ywg8k1q9f87fm6lb56h9xs8-gobject-introspection-1.76.1
  /nix/store/bh5vqznvi0vq9ypzn2d6qxfbcify4ywk-graphite2-1.3.14
  /nix/store/q13wbfpllvcd0b5snssxc4y7jq0cl74i-graphite2-1.3.14-dev
  /nix/store/n04wvmncnbg7griy4myhy1k19bj9m0yy-gsettings-desktop-schemas-44.0
  /nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38
  /nix/store/6z0xc2bvgagm0pz7z25pm9q9rp5qav81-gtk+3-3.24.38-dev
  /nix/store/vhc031p3s7j2bxfdda23k93p2y76r9bv-harfbuzz-7.3.0
  /nix/store/yh6ym7kvm3j3941pg44x99bsvfcc42q1-harfbuzz-7.3.0-dev
  /nix/store/gfxlagj0fa786vh26xnjnrskbhkq2rck-hwdata-0.374
  /nix/store/5q06fsa8as5rp49ys8z3393vqnlmsmas-icu4c-73.2
  /nix/store/s161gvgwvgbr3scrbyf33cm33ps2gslk-icu4c-73.2-dev
  /nix/store/bpb215kyq0ak14sik6npxb22q9lyls66-iptables-1.8.9
  /nix/store/zw19yz8mvl2a04jnzcmjbxknm9gkwd6r-iso-codes-4.15.0
  /nix/store/49gimdv3yw18bkb3dbpp40iljd2nhlbd-json-c-0.16
  /nix/store/qwh4xjs7x1sp6hkj4cfc30fh9p821ry0-json-glib-1.6.6
  /nix/store/5zd85k2fa0j29xh8s5nk4j3ps1kywb0b-libGL-1.6.0
  /nix/store/8gp0sr5qn61f17z8vza7nm32kshbj679-libGL-1.6.0-dev
  /nix/store/nmhx24x3b4vzj76p15ysx94cysz6zwkp-libICE-1.1.1
  /nix/store/g43rkh9lbp9nszblh2s9qngr18rv0ss8-libICE-1.1.1-dev
  /nix/store/kcn5q11wdkq563llypffyinhrwcv9pl1-libSM-1.2.4
  /nix/store/k23l2zi7h7p8yzc835yy637yhxzlpxkg-libSM-1.2.4-dev
  /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6
  /nix/store/1p69wjqjz9gsk0in70758y00a8si9a2p-libX11-1.8.6-dev
  /nix/store/mpg0d292z5m55dp6h7n5a2iiczgw497h-libXScrnSaver-1.2.4
  /nix/store/39dvsflhp75v6m4pnwwl7vhb5g57npi0-libXau-1.0.11
  /nix/store/ak2mmv0p1y3frgn2k571r1ip36f4rhvc-libXau-1.0.11-dev
  /nix/store/ivj1rs7m1682dsx5mp8hcczssg5qlbvr-libXcomposite-0.4.6
  /nix/store/5a3n99sr4ym5lrmbjg6n34pflky5q2j1-libXcomposite-0.4.6-dev
  /nix/store/07ja8axqs9fikhj8ls11mka8vc4cv0nl-libXcursor-1.2.1
  /nix/store/afqpmc62w8iz6iqfpb2bq0lyjifsnhwa-libXcursor-1.2.1-dev
  /nix/store/r6hvi3iinllxc969dx39j3yb4flp8s3v-libXdamage-1.1.6
  /nix/store/4ixy2najvzyirhc9nmhhwwdwnszm9dnq-libXdamage-1.1.6-dev
  /nix/store/n7rw45lry3cmrpvk4y2qvbzk9dxn0vl1-libXdmcp-1.1.4
  /nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5
  /nix/store/6l80fbmpn7njml1v9ld62wmrkzvfhn6q-libXext-1.3.5-dev
  /nix/store/bgk2k177w3ghxb09djcbm94ym1501zaf-libXfixes-6.0.1
  /nix/store/n5ijll6j7flw31gsj8isc3yz0mhpivan-libXfixes-6.0.1-dev
  /nix/store/pg6pafpfszh1qv5xrka2jfrkhzhdrfgk-libXft-2.3.8
  /nix/store/ibg11ixnwvmfggx80npgyicpsrw6rk5g-libXft-2.3.8-dev
  /nix/store/h6c69n8fh6s1ax3gifalzhwjhwbvkx8k-libXi-1.8.1
  /nix/store/2i0z3symfl9sr89fxhcds18r9jsfhpnz-libXi-1.8.1-dev
  /nix/store/w4ylpyqb3hy0racqvrwghi8jmzga07nc-libXinerama-1.1.5
  /nix/store/f1nx66csjfmsw09wfqh7f4l2npkficjz-libXinerama-1.1.5-dev
  /nix/store/arh97xyww2hyxbj82kx49n98sdahgknn-libXrandr-1.5.3
  /nix/store/xs89m58s14hr4jsln4xg8q89xsd90zv6-libXrandr-1.5.3-dev
  /nix/store/bqqp06717vndfmgx65r5np80r9nmv3rz-libXrender-0.9.11
  /nix/store/s5x9dln56ddp3rfw5jjqb60jnqgk0b7y-libXrender-0.9.11-dev
  /nix/store/xbbf2d3sjsd36gnvzn7sd81f3rzffpp0-libXtst-1.2.4
  /nix/store/16xz17sr27a0xyhx3mj8qip0z3r9dmqr-libXxf86vm-1.1.5
  /nix/store/9rx7zgnykpb181p7xws7jfyjwag6psrm-libXxf86vm-1.1.5-dev
  /nix/store/d2zkv2n6i16ak3q6whh4qr9zg9ac0p0n-libapparmor-3.1.6
  /nix/store/2znpd1y8lr5gc726hwfhqah9581wc9pl-libargon2-20190702
  /nix/store/x5dhfc3cb2shynj9459nz27c5i4k0286-libassuan-2.5.6
  /nix/store/yg71wpyiq0qlshc51667iq9w5pacn12c-libbpf-1.2.2
  /nix/store/p7gm5g7lx4z3blv7rwxy6s54cad597il-libbsd-unstable-2023-04-29
  /nix/store/ija3wgrgmhs54wxxwaxzmar88mwxdd52-libcap-2.69
  /nix/store/yg7a5lch7vhi33xim5z50q98615cmdix-libcap-2.69-dev
  /nix/store/vawph0vsv3zwvknk6rhml51lx33lcspd-libcap-ng-0.8.3
  /nix/store/bqdr30vp41r9spw4ch7h6gkshm0n7dsg-libcbor-unstable-2023-01-29
  /nix/store/98s9ygs6c51sa7msax6411n4fs5hfvqc-libdaemon-0.14
  /nix/store/c42x2jx43317rhhs5dd6pxshl00zggzs-libdatrie-2019-12-20-lib
  /nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0
  /nix/store/b5818ggim8liv45pap2prlkb1cpm8ryz-libdeflate-1.18
  /nix/store/qlazgj4ljsh68rvjczzbl5m410hswc56-libdrm-2.4.115
  /nix/store/m42755pjn8lb1vzdzj30pqflxw1yrq6m-libdrm-2.4.115-bin
  /nix/store/7sxr8xfynif6j8jf3lj7hi56dca08k0q-libdrm-2.4.115-dev
  /nix/store/5g9nilk7v6lv4gipybskiv91q36k8ww9-libelf-0.8.13
  /nix/store/5p4jsdwdi9slkq3knark3000a9901pzf-libepoxy-1.5.10
  /nix/store/m2707yjp7p6iw6b1x1r5cks46lsxb4hj-libevent-2.1.12
  /nix/store/fb4kwxfyp8dqibcsgzgacfja0vmg8n65-libffi-3.4.4-dev
  /nix/store/shjbalval2nvi04ldzvkhwzadbp22h93-libfido2-1.13.0
  /nix/store/ivawgp1lp9qhzdcd59fc66iybi01sb5c-libgcrypt-1.10.2
  /nix/store/v8dsxqva19dfz8p92spjplb3j5j2b1zy-libglvnd-1.6.0
  /nix/store/ph801k9y3fygr9ymwn6q4xm0izcrqj0i-libglvnd-1.6.0-dev
  /nix/store/1f92bprph07jipgp3f62cdv9wail3rmx-libgpg-error-1.47
  /nix/store/n2g1i91xv8d22fzqi49mk30s48kv3ax1-libgpg-error-1.47-dev
  /nix/store/camjw7m80m9f2vw0dhbmhq25gaxfb743-libjpeg-turbo-2.1.5.1
  /nix/store/7nads41pnj33y94d0x8825my5xdi6l05-libjpeg-turbo-2.1.5.1-bin
  /nix/store/6savzl6cfzsf0qh06jjpjjcaxi99p4lj-libjpeg-turbo-2.1.5.1-dev
  /nix/store/gsccvwk6a2yjp06yh0qi227jdaa348f3-libkrb5-1.20.1
  /nix/store/fdbn6kncsvg7znfqji7fz0hdm170f22i-libkrb5-1.20.1-dev
  /nix/store/50rmp5x0421yhdwsw3zx1yfq1s7mxrxc-libmd-1.1.0
  /nix/store/61dx5dfxhnabdslpfkr3dli2xi0dlzka-libmicrohttpd-0.9.71
  /nix/store/1abzkgx61ddxq2a99w0w3i19sh0yc453-libmnl-1.0.5
  /nix/store/2m2vvf6srnfgy4f4lh2bxdlmx4s2s0a2-libnetfilter_conntrack-1.0.9
  /nix/store/p9vfmhnfhsxghq7sac3yxa8jhzrq67dj-libnfnetlink-1.0.2
  /nix/store/g0qh7z3d8073n9hfz4fs8r76602cm1qd-libnftnl-1.2.6
  /nix/store/x9xyyr3bl5bakrb7l9p7wbiw62vnhf5s-libnl-3.7.0
  /nix/store/hnpvxnx7gg87441jv645jsgfswba8sar-libnotify-0.8.2
  /nix/store/6fq4ayar9hq04v4i6lb56lla8kjjj4na-libnotify-0.8.2-dev
  /nix/store/6wapscvgyqzimqz0nqb26na2s8kb2yw4-libpaper-1.1.28
  /nix/store/4dd2qbycwrz3kvm52jdx59x4bg5fhpl3-libpcap-1.10.4
  /nix/store/7p6mhdlp6iw22lcgzbnyna4l1457p80p-libpciaccess-0.17
  /nix/store/nzds104y5b8bjhyc5q1xcyhqkwnq9al0-libpng-apng-1.6.40
  /nix/store/mza71hgrjwfwfx377vwrhnr3vmpbc8ib-libpng-apng-1.6.40-dev
  /nix/store/8lzsda91yygq8v86fhsw4sqnwc35rgn1-libpsl-0.21.2
  /nix/store/nkxmk1ygsv7jkfpaldmyjgnpil7jmx8f-librsvg-2.56.3
  /nix/store/lwwc6lfjhz1vpn4d87c4f854x9aahzcp-librsvg-2.56.3-dev
  /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5
  /nix/store/zsgsm8n3z0gdpakn1f4i39ng8vsqmabw-libsecret-0.20.5-dev
  /nix/store/062h4mljzh2jw0dlghl3d75hh5clm2hb-libselinux-3.3
  /nix/store/awv4grwgvsxakdr0a3zwyhrwpp57i837-libsoup-2.74.3
  /nix/store/38k124g2j48il4bdh4ahzibcjnvl12zd-libsoup-3.4.2
  /nix/store/7jc9d5nal3mbqyza62b0fx7hxam2hzyh-libssh2-1.11.0
  /nix/store/bw8bk541xh7kq5sz896b16v2pilk66d7-libssh2-1.11.0-dev
  /nix/store/qw1l1nqirrawbpbjqmd1rnymiwqclfsh-libtasn1-4.19.0
  /nix/store/sdpllfs4g58iz5rd9kx47dviwjwbk4yn-libthai-0.1.29
  /nix/store/h8rwkdfp8h7sz4b3yxx1pr69ckgfwf5b-libtiff-4.5.1
  /nix/store/9b3m3li6fg32xdgyczwnfym3x10gwc6j-libtiff-4.5.1-bin
  /nix/store/ldwsb17ads6079l3sc3x0l1nfmsbpynz-libtiff-4.5.1-dev
  /nix/store/1s4rlaa0l2kmzzxwafyrj5vr714pqdd2-libusb-1.0.26
  /nix/store/c2c5pv3g82m88ykwpv8madnb3sgbr5g8-libuv-1.46.0
  /nix/store/6d63w47qik1m7q2jx0vgiaynr2vkrz19-libuv-1.46.0-dev
  /nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15
  /nix/store/7pq0ccl040pwdpp20hkzcilysrb7iha3-libxcb-1.15-dev
  /nix/store/2jxd1hp6gzg6yirn4jwkkdq332hb20id-libxkbcommon-1.5.0
  /nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2
  /nix/store/rx57jkvdpk9nd3nj48p1j5fc82nvr095-libxkbfile-1.1.2-dev
  /nix/store/qznjbcwwn39dnbd6rppr5gzsl2w916s3-libxshmfence-1.3.2
  /nix/store/cicv6aip28zg3sdq7ijcpz6z1agyfg1m-libxshmfence-1.3.2-dev
  /nix/store/j277iayqyqm5acgryf7nx85shph5iyf2-linux-pam-1.5.2
  /nix/store/daimw9mia5kdgzg9ym81r3d48qwqrx4j-lvm2-2.03.22-lib
  /nix/store/9phplmszc3f7wljnn946js07df970xp3-make-shell-wrapper-hook
  /nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7
  /nix/store/7c4p7m7v3fz9p59inm5i1bqic23gw0q1-mesa-23.1.7-dev
  /nix/store/caq3kv18mrj56i3vxa8z427y0c3sa6jm-mirrors-list
  /nix/store/w0w5c6crn5v0251mb440n81grfdqw42j-nettle-3.9.1
  /nix/store/363q4widnwlhfpscdvb51nfb4n43pzgv-nghttp2-1.54.0
  /nix/store/d8wcnq855p744y9zxf94743smlhiy8zj-nghttp2-1.54.0-dev
  /nix/store/3gxlr4jpj22w64bsn8qby2i5zviv6qm2-nghttp2-1.54.0-lib
  /nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0
  /nix/store/ck0abbwlibcx7hw6rngqnxcz5hzayidb-npth-1.6
  /nix/store/pql3lb6n6xqjl216hxv5s3cl90sm01mc-nspr-4.35
  /nix/store/clnikn5n7iygkrmgq5c63grzaf83r54d-nspr-4.35-dev
  /nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90
  /nix/store/l3b8pnq4yrr1mqqkg1hbb2p48bnw7x6a-nss-3.90-dev
  /nix/store/0jnwjz22v2l1ghyzb444higch147h5n4-openssl-3.0.10
  /nix/store/64xnyf73s19v2hpk6cyr50mxc2x423av-openssl-3.0.10-bin
  /nix/store/v5zp5zdh55bdz3b1wqxmzmpsz8vzh9gp-openssl-3.0.10-dev
  /nix/store/pym51dbjzgqkkwk1rxm56ngvf57aaq0v-p11-kit-0.25.0
  /nix/store/73whspsg86kpg1pf1vq0hhngip8y5cmx-pango-1.50.14
  /nix/store/xcjj3bs4l3zn2mfw3ng72l1d9288c3x3-pango-1.50.14-bin
  /nix/store/m7c1ky35bi0a95fqf4rgga9md4n77sq3-pango-1.50.14-dev
  /nix/store/vzllzj929nfv8qnrs85lxp7gi17lqxzd-pcre-8.45
  /nix/store/lrmqdififvhi4bhn3lmdi6cc20aphyyl-pcsclite-1.9.5
  /nix/store/76ffmfvw4961jhpz1rrga2iqyq5z717w-pixman-0.42.2
  /nix/store/l42chblp58ijwx9asgl282icp87c76xh-publicsuffix-list-unstable-2023-02-16
  /nix/store/mcpkxjl5dlm16wy25gb35zsd0jddfvbc-python3-3.10.12-env
  /nix/store/kk97qywxz7skvdm89ianw3qpdn1spdig-python3.10-pyelftools-0.29
  /nix/store/pdi30qh576mpk6bjmixkgvqls481cj15-ripgrep-13.0.0
  /nix/store/qiwc1r9wkn34wc49q1dbsh7nykwsxhi4-shadow-4.14.0
  /nix/store/1qlmc0bbv7axp1rpnw42yajww25119xi-shared-mime-info-2.2
  /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3
  /nix/store/bxk96zvmahw58i5s09bcx44js8vsrys7-systemd-254.3-dev
  /nix/store/1dpnsjdf0qisghmmdab12324pl743w0w-tcb-1.2
  /nix/store/mc0p3bjjljc2xig1ps7zn3plm5p4jqva-tpm2-tss-4.0.1
  /nix/store/vvn3swm8j2fz6697m4zj1yk7smpjfpb9-tracker-3.5.3
  /nix/store/aca4n2qzi8bzrfajkglfhl1cs0dfslzj-unbound-1.18.0-lib
  /nix/store/hjspq68ljkw2pxlki8mh6shi32s67m89-unzip-6.0
  /nix/store/dzbi7ldiamd2ap1pi30jr2318fdywjxb-util-linux-minimal-2.39.2
  /nix/store/hwv5wjkkl7k0i8ycvdc7ss5krfmm7if8-util-linux-minimal-2.39.2-bin
  /nix/store/xdid3scai1020p5ba9p94xdfhqjqkhqz-util-linux-minimal-2.39.2-dev
  /nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0
  /nix/store/6s38yx313k1n39q2ljh742bkfrx1n7k1-wayland-1.22.0-bin
  /nix/store/yyp4r5ycrbmcffgyd7r068f1dasj9i18-wayland-1.22.0-dev
  /nix/store/4qwq2cr3b6gm6jfgzc6zz18q57pp9a5n-wayland-protocols-1.32
  /nix/store/59qln5h47yp189minivsawbgd3abc86h-wrap-gapps-hook
  /nix/store/wnvvw18r0bhgsk1r84r9n65z5af5k4zw-xcb-util-0.4.1
  /nix/store/1vjfwins3hznhya2pgxm9rgqxjq0n5gi-xcb-util-0.4.1-dev
  /nix/store/096yg7fc67py86w0bm6g7a32npgyh5ic-xkeyboard-config-2.39
  /nix/store/2cbbgjs45xgwihxwr7189qlyy758cjnf-xorgproto-2023.2
  /nix/store/r01pdk6gcln70mw1bw0f68zvnjl4yq0v-xz-5.4.4-dev
copying path '/nix/store/19hwypiqrlq50sp5sp16nmh9zm5lf85h-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/n04wvmncnbg7griy4myhy1k19bj9m0yy-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4qwq2cr3b6gm6jfgzc6zz18q57pp9a5n-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/dzbi7ldiamd2ap1pi30jr2318fdywjxb-util-linux-minimal-2.39.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2cbbgjs45xgwihxwr7189qlyy758cjnf-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h1r15w9yanhfchdr0csdi2fwyj4nsnlj-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/01pp7hvrp22myfsgwlbfdkcb8j5fs5gj-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kl52lgz6v6zd5ym57r3m45h6vpn3w9sc-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/600277w21qqmlx9xd7r49f2ya1vi0vfb-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/gz2lpz41529pdwx157dmwxk0gj94z0d2-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/li74qrdz1gw8i8khwyyqav625rvxgid4-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zw19yz8mvl2a04jnzcmjbxknm9gkwd6r-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pdi30qh576mpk6bjmixkgvqls481cj15-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cmaxl02iqlr3rfzp3mg1iks0bg5zlhij-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hjspq68ljkw2pxlki8mh6shi32s67m89-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/458kqya5y1vxi9l4g26alfj5kwdm5si1-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/fb1z39126yc4ilgh14mx66lxv2sp58w0-curl-8.3.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/mlhib3c2ra8bj36vhxmwqhyxph8a8sgf-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/g9aa7rnkwwsg79zsjn1a1hx5sspb9pn3-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9cjqs6ng6favcnqjb8ihzlpd2c8aw391-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/6q8hxvdlmkpg1i0rr167b99cs1bmgxbg-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mv4yqk7cnrjq31fnvgnmb3a6hha3zl85-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/km60vvxwdbfnfx522xcmisg4knz43hyr-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/qmfxliqa7drz0vamnr475jw5l5j01plx-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bh5vqznvi0vq9ypzn2d6qxfbcify4ywk-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/gfxlagj0fa786vh26xnjnrskbhkq2rck-hwdata-0.374' from 'https://cache.nixos.org'...
copying path '/nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/5q06fsa8as5rp49ys8z3393vqnlmsmas-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/49gimdv3yw18bkb3dbpp40iljd2nhlbd-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/39dvsflhp75v6m4pnwwl7vhb5g57npi0-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/jcjxfkwypgx5w559vqc1z8pnkvr530g3-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/nmhx24x3b4vzj76p15ysx94cysz6zwkp-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3l3iv4iyizj3kqnl8rcfpm33s5rjgl0i-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7dgidqx8k3svc9himx4xdk1jzc2jn90m-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n7rw45lry3cmrpvk4y2qvbzk9dxn0vl1-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/q13wbfpllvcd0b5snssxc4y7jq0cl74i-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2znpd1y8lr5gc726hwfhqah9581wc9pl-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/d2zkv2n6i16ak3q6whh4qr9zg9ac0p0n-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/yg71wpyiq0qlshc51667iq9w5pacn12c-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ln7lz8h88536yy5fp45n7ifrqhbs76ij-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8n240jfdmsb3lnc2qa2vb9dwk638j1lp-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ija3wgrgmhs54wxxwaxzmar88mwxdd52-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/vawph0vsv3zwvknk6rhml51lx33lcspd-libcap-ng-0.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/bqdr30vp41r9spw4ch7h6gkshm0n7dsg-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/98s9ygs6c51sa7msax6411n4fs5hfvqc-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/c42x2jx43317rhhs5dd6pxshl00zggzs-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/g43rkh9lbp9nszblh2s9qngr18rv0ss8-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5g9nilk7v6lv4gipybskiv91q36k8ww9-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/fb4kwxfyp8dqibcsgzgacfja0vmg8n65-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kcn5q11wdkq563llypffyinhrwcv9pl1-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/m2707yjp7p6iw6b1x1r5cks46lsxb4hj-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/yg7a5lch7vhi33xim5z50q98615cmdix-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ak2mmv0p1y3frgn2k571r1ip36f4rhvc-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b5818ggim8liv45pap2prlkb1cpm8ryz-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/1f92bprph07jipgp3f62cdv9wail3rmx-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/camjw7m80m9f2vw0dhbmhq25gaxfb743-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gsccvwk6a2yjp06yh0qi227jdaa348f3-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1abzkgx61ddxq2a99w0w3i19sh0yc453-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/50rmp5x0421yhdwsw3zx1yfq1s7mxrxc-libmd-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p9vfmhnfhsxghq7sac3yxa8jhzrq67dj-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6wapscvgyqzimqz0nqb26na2s8kb2yw4-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/x9xyyr3bl5bakrb7l9p7wbiw62vnhf5s-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k23l2zi7h7p8yzc835yy637yhxzlpxkg-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7p6mhdlp6iw22lcgzbnyna4l1457p80p-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/nzds104y5b8bjhyc5q1xcyhqkwnq9al0-libpng-apng-1.6.40' from 'https://cache.nixos.org'...
copying path '/nix/store/sdpllfs4g58iz5rd9kx47dviwjwbk4yn-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/qw1l1nqirrawbpbjqmd1rnymiwqclfsh-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g0qh7z3d8073n9hfz4fs8r76602cm1qd-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1s4rlaa0l2kmzzxwafyrj5vr714pqdd2-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/p7gm5g7lx4z3blv7rwxy6s54cad597il-libbsd-unstable-2023-04-29' from 'https://cache.nixos.org'...
copying path '/nix/store/j277iayqyqm5acgryf7nx85shph5iyf2-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/qznjbcwwn39dnbd6rppr5gzsl2w916s3-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qlazgj4ljsh68rvjczzbl5m410hswc56-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/c2c5pv3g82m88ykwpv8madnb3sgbr5g8-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/daimw9mia5kdgzg9ym81r3d48qwqrx4j-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qkpd5prdrc6dnqy0wpcqznr83hzn07pi-freetype-2.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7nads41pnj33y94d0x8825my5xdi6l05-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/h8rwkdfp8h7sz4b3yxx1pr69ckgfwf5b-libtiff-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mza71hgrjwfwfx377vwrhnr3vmpbc8ib-libpng-apng-1.6.40-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2m2vvf6srnfgy4f4lh2bxdlmx4s2s0a2-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/x5dhfc3cb2shynj9459nz27c5i4k0286-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/cicv6aip28zg3sdq7ijcpz6z1agyfg1m-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ivawgp1lp9qhzdcd59fc66iybi01sb5c-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9phplmszc3f7wljnn946js07df970xp3-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/6d63w47qik1m7q2jx0vgiaynr2vkrz19-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/caq3kv18mrj56i3vxa8z427y0c3sa6jm-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/6savzl6cfzsf0qh06jjpjjcaxi99p4lj-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w0w5c6crn5v0251mb440n81grfdqw42j-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g1xcykh1rdnzag5lk244az8hr7ddxvh3-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n2g1i91xv8d22fzqi49mk30s48kv3ax1-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m42755pjn8lb1vzdzj30pqflxw1yrq6m-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/363q4widnwlhfpscdvb51nfb4n43pzgv-nghttp2-1.54.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3gxlr4jpj22w64bsn8qby2i5zviv6qm2-nghttp2-1.54.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/pql3lb6n6xqjl216hxv5s3cl90sm01mc-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/0jnwjz22v2l1ghyzb444higch147h5n4-openssl-3.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/4dd2qbycwrz3kvm52jdx59x4bg5fhpl3-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ck0abbwlibcx7hw6rngqnxcz5hzayidb-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/9b3m3li6fg32xdgyczwnfym3x10gwc6j-libtiff-4.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7pq0ccl040pwdpp20hkzcilysrb7iha3-libxcb-1.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7sxr8xfynif6j8jf3lj7hi56dca08k0q-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pym51dbjzgqkkwk1rxm56ngvf57aaq0v-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/d8wcnq855p744y9zxf94743smlhiy8zj-nghttp2-1.54.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vzllzj929nfv8qnrs85lxp7gi17lqxzd-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/clnikn5n7iygkrmgq5c63grzaf83r54d-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lrmqdififvhi4bhn3lmdi6cc20aphyyl-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/kk97qywxz7skvdm89ianw3qpdn1spdig-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/1dpnsjdf0qisghmmdab12324pl743w0w-tcb-1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l42chblp58ijwx9asgl282icp87c76xh-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/76ffmfvw4961jhpz1rrga2iqyq5z717w-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bpb215kyq0ak14sik6npxb22q9lyls66-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/6s38yx313k1n39q2ljh742bkfrx1n7k1-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/shjbalval2nvi04ldzvkhwzadbp22h93-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mc0p3bjjljc2xig1ps7zn3plm5p4jqva-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fdbn6kncsvg7znfqji7fz0hdm170f22i-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aca4n2qzi8bzrfajkglfhl1cs0dfslzj-unbound-1.18.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wnvvw18r0bhgsk1r84r9n65z5af5k4zw-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/49zlp67x0mig24ry9ilpmvvqlhihkn8s-freetype-2.13.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/w1n2fcbcqzhiniwd38wk3186pm7977z7-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8lzsda91yygq8v86fhsw4sqnwc35rgn1-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qiwc1r9wkn34wc49q1dbsh7nykwsxhi4-shadow-4.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/062h4mljzh2jw0dlghl3d75hh5clm2hb-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fyh56cf6jvvmwqfkl3dpjhxxdv8dppf5-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/yyp4r5ycrbmcffgyd7r068f1dasj9i18-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/096yg7fc67py86w0bm6g7a32npgyh5ic-xkeyboard-config-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/1vjfwins3hznhya2pgxm9rgqxjq0n5gi-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r01pdk6gcln70mw1bw0f68zvnjl4yq0v-xz-5.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mcpkxjl5dlm16wy25gb35zsd0jddfvbc-python3-3.10.12-env' from 'https://cache.nixos.org'...
copying path '/nix/store/wrdhsa98f9ciifq4z84vxl3ia79ibmak-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s161gvgwvgbr3scrbyf33cm33ps2gslk-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vibsf4y15zanng0vq0y578wy8lq1iga2-dbus-1.14.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cllimvyblam7j04d0llfqcb71z3073kh-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ivj1rs7m1682dsx5mp8hcczssg5qlbvr-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1p69wjqjz9gsk0in70758y00a8si9a2p-libX11-1.8.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ldwsb17ads6079l3sc3x0l1nfmsbpynz-libtiff-4.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bgk2k177w3ghxb09djcbm94ym1501zaf-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bqqp06717vndfmgx65r5np80r9nmv3rz-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6l80fbmpn7njml1v9ld62wmrkzvfhn6q-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mpg0d292z5m55dp6h7n5a2iiczgw497h-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/07ja8axqs9fikhj8ls11mka8vc4cv0nl-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n5ijll6j7flw31gsj8isc3yz0mhpivan-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r6hvi3iinllxc969dx39j3yb4flp8s3v-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/h6c69n8fh6s1ax3gifalzhwjhwbvkx8k-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/arh97xyww2hyxbj82kx49n98sdahgknn-libXrandr-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/w4ylpyqb3hy0racqvrwghi8jmzga07nc-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/pg6pafpfszh1qv5xrka2jfrkhzhdrfgk-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/n8djskg2xmycn678iy01wrp1v2824z3r-gnutls-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/phgwf74mmw8hi39cf1kjw81yfgsbsfjx-dbus-1.14.8' from 'https://cache.nixos.org'...
copying path '/nix/store/16xz17sr27a0xyhx3mj8qip0z3r9dmqr-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/s5x9dln56ddp3rfw5jjqb60jnqgk0b7y-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hwv5wjkkl7k0i8ycvdc7ss5krfmm7if8-util-linux-minimal-2.39.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/64xnyf73s19v2hpk6cyr50mxc2x423av-openssl-3.0.10-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/afqpmc62w8iz6iqfpb2bq0lyjifsnhwa-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/7jc9d5nal3mbqyza62b0fx7hxam2hzyh-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v8dsxqva19dfz8p92spjplb3j5j2b1zy-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2i0z3symfl9sr89fxhcds18r9jsfhpnz-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f1nx66csjfmsw09wfqh7f4l2npkficjz-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x8vrc1c6r8nn454whr99bxc5hdy5ybjf-nodejs-18.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5a3n99sr4ym5lrmbjg6n34pflky5q2j1-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2jxd1hp6gzg6yirn4jwkkdq332hb20id-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4ixy2najvzyirhc9nmhhwwdwnszm9dnq-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xs89m58s14hr4jsln4xg8q89xsd90zv6-libXrandr-1.5.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ibg11ixnwvmfggx80npgyicpsrw6rk5g-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xbbf2d3sjsd36gnvzn7sd81f3rzffpp0-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/9rx7zgnykpb181p7xws7jfyjwag6psrm-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rx57jkvdpk9nd3nj48p1j5fc82nvr095-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cmx88a7pb119dqgrckilpm9ia6b6v15f-dbus-1.14.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b220yw87bc1arami0fyv1y9yh3cqya5r-curl-8.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v5zp5zdh55bdz3b1wqxmzmpsz8vzh9gp-openssl-3.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5zd85k2fa0j29xh8s5nk4j3ps1kywb0b-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ph801k9y3fygr9ymwn6q4xm0izcrqj0i-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/61dx5dfxhnabdslpfkr3dli2xi0dlzka-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/l3b8pnq4yrr1mqqkg1hbb2p48bnw7x6a-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xdid3scai1020p5ba9p94xdfhqjqkhqz-util-linux-minimal-2.39.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g6m6pbi3zr7abxb36mshw0mn4w0sry97-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/avzxqn42bgpkkf1cv5ngg25gjfx1jk7y-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/gz865vffhvi3zcnswm9k6jnzg2ar948k-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/chwjj41lm8mbl2vzpkhs1vfan5bs9y92-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wjgc9ngj49a2wn74hdjdv6fkhk4ik3r3-glib-2.76.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vhc031p3s7j2bxfdda23k93p2y76r9bv-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qwh4xjs7x1sp6hkj4cfc30fh9p821ry0-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5p4jsdwdi9slkq3knark3000a9901pzf-libepoxy-1.5.10' from 'https://cache.nixos.org'...
building '/nix/store/yb0kw5wy3c3n4f9f0kja9xabffjbyy42-code-url-handler.desktop.drv'...
building '/nix/store/r5wl6hnks4lj5zz48gcf74gaihisxxn2-code.desktop.drv'...
copying path '/nix/store/6iaryjzilbp8093c91aryb4ffddy9js3-curl-8.3.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/awv4grwgvsxakdr0a3zwyhrwpp57i837-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/7c4p7m7v3fz9p59inm5i1bqic23gw0q1-mesa-23.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j1lq65xv867d29krzbjlms7zimm9qhid-cups-2.4.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/38k124g2j48il4bdh4ahzibcjnvl12zd-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bw8bk541xh7kq5sz896b16v2pilk66d7-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8gp0sr5qn61f17z8vza7nm32kshbj679-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f716sk6ysnygz5nyj2x99s28f4zczc8a-glib-2.76.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3' from 'https://cache.nixos.org'...
copying path '/nix/store/1qlmc0bbv7axp1rpnw42yajww25119xi-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jspwkkl74pilj802cm3r6vaf1dazqd5c-curl-8.3.0-dev' from 'https://cache.nixos.org'...
/nix/store/4q8ba3f07k1rw95wj27vd6ynzdjhasl0-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/228fw2a3ygi1hn5lwib0731f01zsywnb-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6s8d670v4ywg8k1q9f87fm6lb56h9xs8-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hnpvxnx7gg87441jv645jsgfswba8sar-libnotify-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/n0l6y1j8xiky4ikb1a912ayh57vsccyc-cups-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/kks10biryw8ap9q56iiw6mqp9l7jfg4r-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zsgsm8n3z0gdpakn1f4i39ng8vsqmabw-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/73whspsg86kpg1pf1vq0hhngip8y5cmx-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/17kkirn4f1lxq9n85vhf20rx8znldl08-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yh6ym7kvm3j3941pg44x99bsvfcc42q1-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3cgac8kwrg0awz7g3pr2xzkk7k1bv5a1-electron-asar-3.2.4' from 'https://cache.nixos.org'...
building '/nix/store/768g3xvmrhgb39sai0j0plqpkd1y7pw5-VSCode_1.82.3_linux-x64.tar.gz.drv'...
copying path '/nix/store/6fq4ayar9hq04v4i6lb56lla8kjjj4na-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nkxmk1ygsv7jkfpaldmyjgnpil7jmx8f-librsvg-2.56.3' from 'https://cache.nixos.org'...
copying path '/nix/store/xcjj3bs4l3zn2mfw3ng72l1d9288c3x3-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vvn3swm8j2fz6697m4zj1yk7smpjfpb9-tracker-3.5.3' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.82.3/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134  100   134    0     0   1763      0 --:--:-- --:--:-- --:--:--  1786
copying path '/nix/store/bxk96zvmahw58i5s09bcx44js8vsrys7-systemd-254.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...
copying path '/nix/store/688irgw7zpf6iq4fx88bqib0zyhwbm63-cups-2.4.6-dev' from 'https://cache.nixos.org'...
100  129M  100  129M    0     0   108M      0  0:00:01  0:00:01 --:--:--  134M
copying path '/nix/store/m7c1ky35bi0a95fqf4rgga9md4n77sq3-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lwwc6lfjhz1vpn4d87c4f854x9aahzcp-librsvg-2.56.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/0wvwyxs38vmkxdnrz5g5na14rldzsdlj-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6z0xc2bvgagm0pz7z25pm9q9rp5qav81-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/59qln5h47yp189minivsawbgd3abc86h-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/0qmwjw3cpzcfyp7b1k2q3m05lsijipys-vscode-1.82.3.drv'...
unpacking sources
unpacking source archive /nix/store/72xdinlrz0lh27r54hj93wlz9xq0fssn-VSCode_1.82.3_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1696243801 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/chrome-sandbox
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libffmpeg.so
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libvulkan.so.1
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libEGL.so
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libGLESv2.so
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/code
shrinking /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/bin/code-tunnel
checking for references to /build/ in /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3...
patching script interpreter paths in /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/hjspq68ljkw2pxlki8mh6shi32s67m89-unzip-6.0/lib'),
          PosixPath('/nix/store/cllimvyblam7j04d0llfqcb71z3073kh-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/jcjxfkwypgx5w559vqc1z8pnkvr530g3-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/3cgac8kwrg0awz7g3pr2xzkk7k1bv5a1-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/59qln5h47yp189minivsawbgd3abc86h-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/9phplmszc3f7wljnn946js07df970xp3-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/kl52lgz6v6zd5ym57r3m45h6vpn3w9sc-die-hook/lib'),
          PosixPath('/nix/store/6z0xc2bvgagm0pz7z25pm9q9rp5qav81-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/0wvwyxs38vmkxdnrz5g5na14rldzsdlj-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/cmx88a7pb119dqgrckilpm9ia6b6v15f-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/li74qrdz1gw8i8khwyyqav625rvxgid4-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/q7gkbmmxwai8idqigl9kyv2a7vhppz92-expat-2.5.0/lib'),
          PosixPath('/nix/store/vibsf4y15zanng0vq0y578wy8lq1iga2-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/phgwf74mmw8hi39cf1kjw81yfgsbsfjx-dbus-1.14.8/lib'),
          PosixPath('/nix/store/f716sk6ysnygz5nyj2x99s28f4zczc8a-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/9m8fx7phv5gr67b2yd5a43p287hg10g0-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib'),
          PosixPath('/nix/store/fb4kwxfyp8dqibcsgzgacfja0vmg8n65-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/35badg7gpxkhyzcrdyh2dfi9wfd43phz-libffi-3.4.4/lib'),
          PosixPath('/nix/store/gzk32jyj8r3l4yhjn80gl10p355g3ngi-gettext-0.21.1/lib'),
          PosixPath('/nix/store/km60vvxwdbfnfx522xcmisg4knz43hyr-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/wjgc9ngj49a2wn74hdjdv6fkhk4ik3r3-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib'),
          PosixPath('/nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/17kkirn4f1lxq9n85vhf20rx8znldl08-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/wrdhsa98f9ciifq4z84vxl3ia79ibmak-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/49zlp67x0mig24ry9ilpmvvqlhihkn8s-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/cmaxl02iqlr3rfzp3mg1iks0bg5zlhij-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/gxknjk51s7q86llkbzpaqv43kflj9d8j-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/6947mfg2jlid97cnvzvc6cvv6wpj2yhg-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/xz08admjq3viprgxnb6gc9xvbbhdxq7h-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/bxj4ikpsivmjfinc2qam1li65dp6nngm-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/cz12qbfa5f6n51gb77zlfq71v07xapdx-brotli-1.1.0/lib'),
          PosixPath('/nix/store/mza71hgrjwfwfx377vwrhnr3vmpbc8ib-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/nzds104y5b8bjhyc5q1xcyhqkwnq9al0-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/qkpd5prdrc6dnqy0wpcqznr83hzn07pi-freetype-2.13.1/lib'),
          PosixPath('/nix/store/fyh56cf6jvvmwqfkl3dpjhxxdv8dppf5-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/76ffmfvw4961jhpz1rrga2iqyq5z717w-pixman-0.42.2/lib'),
          PosixPath('/nix/store/6l80fbmpn7njml1v9ld62wmrkzvfhn6q-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/2cbbgjs45xgwihxwr7189qlyy758cjnf-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/ak2mmv0p1y3frgn2k571r1ip36f4rhvc-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/39dvsflhp75v6m4pnwwl7vhb5g57npi0-libXau-1.0.11/lib'),
          PosixPath('/nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib'),
          PosixPath('/nix/store/s5x9dln56ddp3rfw5jjqb60jnqgk0b7y-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/1p69wjqjz9gsk0in70758y00a8si9a2p-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/7pq0ccl040pwdpp20hkzcilysrb7iha3-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib'),
          PosixPath('/nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib'),
          PosixPath('/nix/store/bqqp06717vndfmgx65r5np80r9nmv3rz-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/1vjfwins3hznhya2pgxm9rgqxjq0n5gi-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/wnvvw18r0bhgsk1r84r9n65z5af5k4zw-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/8gp0sr5qn61f17z8vza7nm32kshbj679-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/5zd85k2fa0j29xh8s5nk4j3ps1kywb0b-libGL-1.6.0/lib'),
          PosixPath('/nix/store/v8dsxqva19dfz8p92spjplb3j5j2b1zy-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/ph801k9y3fygr9ymwn6q4xm0izcrqj0i-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/chwjj41lm8mbl2vzpkhs1vfan5bs9y92-cairo-1.16.0/lib'),
          PosixPath('/nix/store/7dgidqx8k3svc9himx4xdk1jzc2jn90m-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/mv4yqk7cnrjq31fnvgnmb3a6hha3zl85-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/kks10biryw8ap9q56iiw6mqp9l7jfg4r-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/ldwsb17ads6079l3sc3x0l1nfmsbpynz-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/b5818ggim8liv45pap2prlkb1cpm8ryz-libdeflate-1.18/lib'),
          PosixPath('/nix/store/6savzl6cfzsf0qh06jjpjjcaxi99p4lj-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/7nads41pnj33y94d0x8825my5xdi6l05-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/camjw7m80m9f2vw0dhbmhq25gaxfb743-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/r01pdk6gcln70mw1bw0f68zvnjl4yq0v-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/sb3sxnp4g40gfw758a0m4sjm7slvmax9-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/xa1bg4dk78cx7g9zqqs0akhv0my9l7w5-xz-5.4.4/lib'),
          PosixPath('/nix/store/9b3m3li6fg32xdgyczwnfym3x10gwc6j-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/h8rwkdfp8h7sz4b3yxx1pr69ckgfwf5b-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/gz865vffhvi3zcnswm9k6jnzg2ar948k-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/n04wvmncnbg7griy4myhy1k19bj9m0yy-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/g43rkh9lbp9nszblh2s9qngr18rv0ss8-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/nmhx24x3b4vzj76p15ysx94cysz6zwkp-libICE-1.1.1/lib'),
          PosixPath('/nix/store/k23l2zi7h7p8yzc835yy637yhxzlpxkg-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/kcn5q11wdkq563llypffyinhrwcv9pl1-libSM-1.2.4/lib'),
          PosixPath('/nix/store/5a3n99sr4ym5lrmbjg6n34pflky5q2j1-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/n5ijll6j7flw31gsj8isc3yz0mhpivan-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/bgk2k177w3ghxb09djcbm94ym1501zaf-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/ivj1rs7m1682dsx5mp8hcczssg5qlbvr-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/afqpmc62w8iz6iqfpb2bq0lyjifsnhwa-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/07ja8axqs9fikhj8ls11mka8vc4cv0nl-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/4ixy2najvzyirhc9nmhhwwdwnszm9dnq-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/r6hvi3iinllxc969dx39j3yb4flp8s3v-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/2i0z3symfl9sr89fxhcds18r9jsfhpnz-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/h6c69n8fh6s1ax3gifalzhwjhwbvkx8k-libXi-1.8.1/lib'),
          PosixPath('/nix/store/xs89m58s14hr4jsln4xg8q89xsd90zv6-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/arh97xyww2hyxbj82kx49n98sdahgknn-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/m7c1ky35bi0a95fqf4rgga9md4n77sq3-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/yh6ym7kvm3j3941pg44x99bsvfcc42q1-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/q13wbfpllvcd0b5snssxc4y7jq0cl74i-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/bh5vqznvi0vq9ypzn2d6qxfbcify4ywk-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/vhc031p3s7j2bxfdda23k93p2y76r9bv-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/ibg11ixnwvmfggx80npgyicpsrw6rk5g-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/pg6pafpfszh1qv5xrka2jfrkhzhdrfgk-libXft-2.3.8/lib'),
          PosixPath('/nix/store/xcjj3bs4l3zn2mfw3ng72l1d9288c3x3-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/73whspsg86kpg1pf1vq0hhngip8y5cmx-pango-1.50.14/lib'),
          PosixPath('/nix/store/yyp4r5ycrbmcffgyd7r068f1dasj9i18-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/6s38yx313k1n39q2ljh742bkfrx1n7k1-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib'),
          PosixPath('/nix/store/4qwq2cr3b6gm6jfgzc6zz18q57pp9a5n-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/f1nx66csjfmsw09wfqh7f4l2npkficjz-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/w4ylpyqb3hy0racqvrwghi8jmzga07nc-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/688irgw7zpf6iq4fx88bqib0zyhwbm63-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/8n240jfdmsb3lnc2qa2vb9dwk638j1lp-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/qmfxliqa7drz0vamnr475jw5l5j01plx-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/j1lq65xv867d29krzbjlms7zimm9qhid-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/n0l6y1j8xiky4ikb1a912ayh57vsccyc-cups-2.4.6/lib'),
          PosixPath('/nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/lwwc6lfjhz1vpn4d87c4f854x9aahzcp-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/nkxmk1ygsv7jkfpaldmyjgnpil7jmx8f-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/ay0p9mbw1w3zkvwzx3c94xq7x8jrn9wq-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/yllcj971mwa0rvgwvd876a52391m8s9y-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/mc6q3cdz5s0p1aj4y586bglsfsnsf2k8-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/zsgsm8n3z0gdpakn1f4i39ng8vsqmabw-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/mpg0d292z5m55dp6h7n5a2iiczgw497h-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/cicv6aip28zg3sdq7ijcpz6z1agyfg1m-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/qznjbcwwn39dnbd6rppr5gzsl2w916s3-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/s64na02z7fd3q6d04br9ivbdrqcmx5vj-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/lib'),
          PosixPath('/nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/n2g1i91xv8d22fzqi49mk30s48kv3ax1-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/1f92bprph07jipgp3f62cdv9wail3rmx-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/ln7lz8h88536yy5fp45n7ifrqhbs76ij-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/clnikn5n7iygkrmgq5c63grzaf83r54d-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/pql3lb6n6xqjl216hxv5s3cl90sm01mc-nspr-4.35/lib'),
          PosixPath('/nix/store/l3b8pnq4yrr1mqqkg1hbb2p48bnw7x6a-nss-3.90-dev/lib'),
          PosixPath('/nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90/lib'),
          PosixPath('/nix/store/xbbf2d3sjsd36gnvzn7sd81f3rzffpp0-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/rx57jkvdpk9nd3nj48p1j5fc82nvr095-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/yg7a5lch7vhi33xim5z50q98615cmdix-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/3l3iv4iyizj3kqnl8rcfpm33s5rjgl0i-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/6q8hxvdlmkpg1i0rr167b99cs1bmgxbg-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/9fn3zfrq6qg7z1c3sls9lm801fnglbpy-attr-2.5.1/lib'),
          PosixPath('/nix/store/k2r9b5cgbwm8crzbd3p5az912r8n4wmz-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/ija3wgrgmhs54wxxwaxzmar88mwxdd52-libcap-2.69/lib'),
          PosixPath('/nix/store/bxk96zvmahw58i5s09bcx44js8vsrys7-systemd-254.3-dev/lib'),
          PosixPath('/nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib'),
          PosixPath('/nix/store/6fq4ayar9hq04v4i6lb56lla8kjjj4na-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/hnpvxnx7gg87441jv645jsgfswba8sar-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/xdid3scai1020p5ba9p94xdfhqjqkhqz-util-linux-minimal-2.39.2-dev/lib'),
          PosixPath('/nix/store/hwv5wjkkl7k0i8ycvdc7ss5krfmm7if8-util-linux-minimal-2.39.2-bin/lib'),
          PosixPath('/nix/store/w9w9phl4c7cw3c30rgd3gqmwzpq3z96x-util-linux-minimal-2.39.2-lib/lib'),
          PosixPath('/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/7sxr8xfynif6j8jf3lj7hi56dca08k0q-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/m42755pjn8lb1vzdzj30pqflxw1yrq6m-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/qlazgj4ljsh68rvjczzbl5m410hswc56-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/7c4p7m7v3fz9p59inm5i1bqic23gw0q1-mesa-23.1.7-dev/lib'),
          PosixPath('/nix/store/9rx7zgnykpb181p7xws7jfyjwag6psrm-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/16xz17sr27a0xyhx3mj8qip0z3r9dmqr-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7/lib'),
          PosixPath('/nix/store/hjspq68ljkw2pxlki8mh6shi32s67m89-unzip-6.0/lib'),
          PosixPath('/nix/store/cllimvyblam7j04d0llfqcb71z3073kh-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/jcjxfkwypgx5w559vqc1z8pnkvr530g3-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/3cgac8kwrg0awz7g3pr2xzkk7k1bv5a1-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/59qln5h47yp189minivsawbgd3abc86h-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/9phplmszc3f7wljnn946js07df970xp3-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/kl52lgz6v6zd5ym57r3m45h6vpn3w9sc-die-hook/lib'),
          PosixPath('/nix/store/6z0xc2bvgagm0pz7z25pm9q9rp5qav81-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/0wvwyxs38vmkxdnrz5g5na14rldzsdlj-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/cmx88a7pb119dqgrckilpm9ia6b6v15f-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/li74qrdz1gw8i8khwyyqav625rvxgid4-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/q7gkbmmxwai8idqigl9kyv2a7vhppz92-expat-2.5.0/lib'),
          PosixPath('/nix/store/vibsf4y15zanng0vq0y578wy8lq1iga2-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/phgwf74mmw8hi39cf1kjw81yfgsbsfjx-dbus-1.14.8/lib'),
          PosixPath('/nix/store/f716sk6ysnygz5nyj2x99s28f4zczc8a-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/9m8fx7phv5gr67b2yd5a43p287hg10g0-zlib-1.3-dev/lib'),
          PosixPath('/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib'),
          PosixPath('/nix/store/fb4kwxfyp8dqibcsgzgacfja0vmg8n65-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/35badg7gpxkhyzcrdyh2dfi9wfd43phz-libffi-3.4.4/lib'),
          PosixPath('/nix/store/gzk32jyj8r3l4yhjn80gl10p355g3ngi-gettext-0.21.1/lib'),
          PosixPath('/nix/store/km60vvxwdbfnfx522xcmisg4knz43hyr-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/wjgc9ngj49a2wn74hdjdv6fkhk4ik3r3-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib'),
          PosixPath('/nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/17kkirn4f1lxq9n85vhf20rx8znldl08-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/wrdhsa98f9ciifq4z84vxl3ia79ibmak-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/49zlp67x0mig24ry9ilpmvvqlhihkn8s-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/cmaxl02iqlr3rfzp3mg1iks0bg5zlhij-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/gxknjk51s7q86llkbzpaqv43kflj9d8j-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/6947mfg2jlid97cnvzvc6cvv6wpj2yhg-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/xz08admjq3viprgxnb6gc9xvbbhdxq7h-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/bxj4ikpsivmjfinc2qam1li65dp6nngm-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/cz12qbfa5f6n51gb77zlfq71v07xapdx-brotli-1.1.0/lib'),
          PosixPath('/nix/store/mza71hgrjwfwfx377vwrhnr3vmpbc8ib-libpng-apng-1.6.40-dev/lib'),
          PosixPath('/nix/store/nzds104y5b8bjhyc5q1xcyhqkwnq9al0-libpng-apng-1.6.40/lib'),
          PosixPath('/nix/store/qkpd5prdrc6dnqy0wpcqznr83hzn07pi-freetype-2.13.1/lib'),
          PosixPath('/nix/store/fyh56cf6jvvmwqfkl3dpjhxxdv8dppf5-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/76ffmfvw4961jhpz1rrga2iqyq5z717w-pixman-0.42.2/lib'),
          PosixPath('/nix/store/6l80fbmpn7njml1v9ld62wmrkzvfhn6q-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/2cbbgjs45xgwihxwr7189qlyy758cjnf-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/ak2mmv0p1y3frgn2k571r1ip36f4rhvc-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/39dvsflhp75v6m4pnwwl7vhb5g57npi0-libXau-1.0.11/lib'),
          PosixPath('/nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib'),
          PosixPath('/nix/store/s5x9dln56ddp3rfw5jjqb60jnqgk0b7y-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/1p69wjqjz9gsk0in70758y00a8si9a2p-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/7pq0ccl040pwdpp20hkzcilysrb7iha3-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib'),
          PosixPath('/nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib'),
          PosixPath('/nix/store/bqqp06717vndfmgx65r5np80r9nmv3rz-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/1vjfwins3hznhya2pgxm9rgqxjq0n5gi-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/wnvvw18r0bhgsk1r84r9n65z5af5k4zw-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/8gp0sr5qn61f17z8vza7nm32kshbj679-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/5zd85k2fa0j29xh8s5nk4j3ps1kywb0b-libGL-1.6.0/lib'),
          PosixPath('/nix/store/v8dsxqva19dfz8p92spjplb3j5j2b1zy-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/ph801k9y3fygr9ymwn6q4xm0izcrqj0i-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/chwjj41lm8mbl2vzpkhs1vfan5bs9y92-cairo-1.16.0/lib'),
          PosixPath('/nix/store/7dgidqx8k3svc9himx4xdk1jzc2jn90m-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/mv4yqk7cnrjq31fnvgnmb3a6hha3zl85-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/kks10biryw8ap9q56iiw6mqp9l7jfg4r-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/ldwsb17ads6079l3sc3x0l1nfmsbpynz-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/b5818ggim8liv45pap2prlkb1cpm8ryz-libdeflate-1.18/lib'),
          PosixPath('/nix/store/6savzl6cfzsf0qh06jjpjjcaxi99p4lj-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/7nads41pnj33y94d0x8825my5xdi6l05-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/camjw7m80m9f2vw0dhbmhq25gaxfb743-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/r01pdk6gcln70mw1bw0f68zvnjl4yq0v-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/sb3sxnp4g40gfw758a0m4sjm7slvmax9-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/xa1bg4dk78cx7g9zqqs0akhv0my9l7w5-xz-5.4.4/lib'),
          PosixPath('/nix/store/9b3m3li6fg32xdgyczwnfym3x10gwc6j-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/h8rwkdfp8h7sz4b3yxx1pr69ckgfwf5b-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/gz865vffhvi3zcnswm9k6jnzg2ar948k-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/n04wvmncnbg7griy4myhy1k19bj9m0yy-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/g43rkh9lbp9nszblh2s9qngr18rv0ss8-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/nmhx24x3b4vzj76p15ysx94cysz6zwkp-libICE-1.1.1/lib'),
          PosixPath('/nix/store/k23l2zi7h7p8yzc835yy637yhxzlpxkg-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/kcn5q11wdkq563llypffyinhrwcv9pl1-libSM-1.2.4/lib'),
          PosixPath('/nix/store/5a3n99sr4ym5lrmbjg6n34pflky5q2j1-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/n5ijll6j7flw31gsj8isc3yz0mhpivan-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/bgk2k177w3ghxb09djcbm94ym1501zaf-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/ivj1rs7m1682dsx5mp8hcczssg5qlbvr-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/afqpmc62w8iz6iqfpb2bq0lyjifsnhwa-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/07ja8axqs9fikhj8ls11mka8vc4cv0nl-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/4ixy2najvzyirhc9nmhhwwdwnszm9dnq-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/r6hvi3iinllxc969dx39j3yb4flp8s3v-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/2i0z3symfl9sr89fxhcds18r9jsfhpnz-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/h6c69n8fh6s1ax3gifalzhwjhwbvkx8k-libXi-1.8.1/lib'),
          PosixPath('/nix/store/xs89m58s14hr4jsln4xg8q89xsd90zv6-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/arh97xyww2hyxbj82kx49n98sdahgknn-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/m7c1ky35bi0a95fqf4rgga9md4n77sq3-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/yh6ym7kvm3j3941pg44x99bsvfcc42q1-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/q13wbfpllvcd0b5snssxc4y7jq0cl74i-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/bh5vqznvi0vq9ypzn2d6qxfbcify4ywk-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/vhc031p3s7j2bxfdda23k93p2y76r9bv-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/ibg11ixnwvmfggx80npgyicpsrw6rk5g-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/pg6pafpfszh1qv5xrka2jfrkhzhdrfgk-libXft-2.3.8/lib'),
          PosixPath('/nix/store/xcjj3bs4l3zn2mfw3ng72l1d9288c3x3-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/73whspsg86kpg1pf1vq0hhngip8y5cmx-pango-1.50.14/lib'),
          PosixPath('/nix/store/yyp4r5ycrbmcffgyd7r068f1dasj9i18-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/6s38yx313k1n39q2ljh742bkfrx1n7k1-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib'),
          PosixPath('/nix/store/4qwq2cr3b6gm6jfgzc6zz18q57pp9a5n-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/f1nx66csjfmsw09wfqh7f4l2npkficjz-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/w4ylpyqb3hy0racqvrwghi8jmzga07nc-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/688irgw7zpf6iq4fx88bqib0zyhwbm63-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/8n240jfdmsb3lnc2qa2vb9dwk638j1lp-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/qmfxliqa7drz0vamnr475jw5l5j01plx-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/j1lq65xv867d29krzbjlms7zimm9qhid-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/n0l6y1j8xiky4ikb1a912ayh57vsccyc-cups-2.4.6/lib'),
          PosixPath('/nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/lwwc6lfjhz1vpn4d87c4f854x9aahzcp-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/nkxmk1ygsv7jkfpaldmyjgnpil7jmx8f-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/ay0p9mbw1w3zkvwzx3c94xq7x8jrn9wq-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/yllcj971mwa0rvgwvd876a52391m8s9y-update-autotools-gnu-config-scripts-hook/lib'),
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
          PosixPath('/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/mc6q3cdz5s0p1aj4y586bglsfsnsf2k8-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/zsgsm8n3z0gdpakn1f4i39ng8vsqmabw-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/mpg0d292z5m55dp6h7n5a2iiczgw497h-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/cicv6aip28zg3sdq7ijcpz6z1agyfg1m-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/qznjbcwwn39dnbd6rppr5gzsl2w916s3-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/s64na02z7fd3q6d04br9ivbdrqcmx5vj-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/h5kvfrjmpw792v8jg7nrzfkffmn0iyy8-gcc-12.3.0/lib'),
          PosixPath('/nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/n2g1i91xv8d22fzqi49mk30s48kv3ax1-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/1f92bprph07jipgp3f62cdv9wail3rmx-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/ln7lz8h88536yy5fp45n7ifrqhbs76ij-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/clnikn5n7iygkrmgq5c63grzaf83r54d-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/pql3lb6n6xqjl216hxv5s3cl90sm01mc-nspr-4.35/lib'),
          PosixPath('/nix/store/l3b8pnq4yrr1mqqkg1hbb2p48bnw7x6a-nss-3.90-dev/lib'),
          PosixPath('/nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90/lib'),
          PosixPath('/nix/store/xbbf2d3sjsd36gnvzn7sd81f3rzffpp0-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/rx57jkvdpk9nd3nj48p1j5fc82nvr095-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/yg7a5lch7vhi33xim5z50q98615cmdix-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/3l3iv4iyizj3kqnl8rcfpm33s5rjgl0i-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/6q8hxvdlmkpg1i0rr167b99cs1bmgxbg-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/9fn3zfrq6qg7z1c3sls9lm801fnglbpy-attr-2.5.1/lib'),
          PosixPath('/nix/store/k2r9b5cgbwm8crzbd3p5az912r8n4wmz-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/ija3wgrgmhs54wxxwaxzmar88mwxdd52-libcap-2.69/lib'),
          PosixPath('/nix/store/bxk96zvmahw58i5s09bcx44js8vsrys7-systemd-254.3-dev/lib'),
          PosixPath('/nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib'),
          PosixPath('/nix/store/6fq4ayar9hq04v4i6lb56lla8kjjj4na-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/hnpvxnx7gg87441jv645jsgfswba8sar-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/xdid3scai1020p5ba9p94xdfhqjqkhqz-util-linux-minimal-2.39.2-dev/lib'),
          PosixPath('/nix/store/hwv5wjkkl7k0i8ycvdc7ss5krfmm7if8-util-linux-minimal-2.39.2-bin/lib'),
          PosixPath('/nix/store/w9w9phl4c7cw3c30rgd3gqmwzpq3z96x-util-linux-minimal-2.39.2-lib/lib'),
          PosixPath('/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/7sxr8xfynif6j8jf3lj7hi56dca08k0q-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/m42755pjn8lb1vzdzj30pqflxw1yrq6m-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/qlazgj4ljsh68rvjczzbl5m410hswc56-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/7c4p7m7v3fz9p59inm5i1bqic23gw0q1-mesa-23.1.7-dev/lib'),
          PosixPath('/nix/store/9rx7zgnykpb181p7xws7jfyjwag6psrm-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/16xz17sr27a0xyhx3mj8qip0z3r9dmqr-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7/lib')],
 'paths': [PosixPath('/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib'),
                          PosixPath('/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib')]}
setting interpreter of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib:/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib:/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib:/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib:/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib:/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib:/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib:/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib:/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib
    libXext.so.6 -> found: /nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib:/nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib:/nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/code
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/code
    libffmpeg.so -> found: /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgio-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libnss3.so -> found: /nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90/lib
    libsmime3.so -> found: /nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90/lib
    libnspr4.so -> found: /nix/store/pql3lb6n6xqjl216hxv5s3cl90sm01mc-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/vibsf4y15zanng0vq0y578wy8lq1iga2-dbus-1.14.8-lib/lib
    libdrm.so.2 -> found: /nix/store/qlazgj4ljsh68rvjczzbl5m410hswc56-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/73whspsg86kpg1pf1vq0hhngip8y5cmx-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/chwjj41lm8mbl2vzpkhs1vfan5bs9y92-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib
    libXcomposite.so.1 -> found: /nix/store/ivj1rs7m1682dsx5mp8hcczssg5qlbvr-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/r6hvi3iinllxc969dx39j3yb4flp8s3v-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/bgk2k177w3ghxb09djcbm94ym1501zaf-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/arh97xyww2hyxbj82kx49n98sdahgknn-libXrandr-1.5.3/lib
    libgbm.so.1 -> found: /nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7/lib
    libexpat.so.1 -> found: /nix/store/q7gkbmmxwai8idqigl9kyv2a7vhppz92-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib
    libxkbcommon.so.0 -> found: /nix/store/2jxd1hp6gzg6yirn4jwkkdq332hb20id-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib:/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib:/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib:/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib:/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode:/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib:/nix/store/mbyn9dp2pf3vfsp82g0a289ldck3xibw-nss-3.90/lib:/nix/store/pql3lb6n6xqjl216hxv5s3cl90sm01mc-nspr-4.35/lib:/nix/store/ankrf1y49k3f4svsr7pc3g94p2zqchni-at-spi2-core-2.48.3/lib:/nix/store/vibsf4y15zanng0vq0y578wy8lq1iga2-dbus-1.14.8-lib/lib:/nix/store/qlazgj4ljsh68rvjczzbl5m410hswc56-libdrm-2.4.115/lib:/nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38/lib:/nix/store/73whspsg86kpg1pf1vq0hhngip8y5cmx-pango-1.50.14/lib:/nix/store/chwjj41lm8mbl2vzpkhs1vfan5bs9y92-cairo-1.16.0/lib:/nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib:/nix/store/ivj1rs7m1682dsx5mp8hcczssg5qlbvr-libXcomposite-0.4.6/lib:/nix/store/r6hvi3iinllxc969dx39j3yb4flp8s3v-libXdamage-1.1.6/lib:/nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib:/nix/store/bgk2k177w3ghxb09djcbm94ym1501zaf-libXfixes-6.0.1/lib:/nix/store/arh97xyww2hyxbj82kx49n98sdahgknn-libXrandr-1.5.3/lib:/nix/store/ja4ax8704yaap28a9v0xqbpx2ag8sckc-mesa-23.1.7/lib:/nix/store/q7gkbmmxwai8idqigl9kyv2a7vhppz92-expat-2.5.0/lib:/nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib:/nix/store/2jxd1hp6gzg6yirn4jwkkdq332hb20id-libxkbcommon-1.5.0/lib:/nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib:/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib:/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib:/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib:/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib:/nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib:/nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib:/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib:/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib:/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib:/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib:/nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib:/nix/store/xldmxxxb97c0bfl9pp51xjr6h5gs1fyr-libxkbfile-1.1.2/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8wfwwp15vbb5zn5n5v06an11ij05m81q-libkrb5-1.20.1/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib
    libgcc_s.so.1 -> found: /nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/1zmmnm0r0bdga398rl7fc7s4hkyqxjk4-systemd-254.3/lib:/nix/store/170wqq87z5ys9j3qisfd0zgyc1zix5qf-fontconfig-2.14.2-lib/lib:/nix/store/0glzz4y388vhqv3n2wh12ngc92220sii-libdbusmenu-glib-16.04.0/lib:/nix/store/9a9hfbv339z3jla9j59ql9q17wrs8sk1-wayland-1.22.0/lib:/nix/store/bw9cbmr79pygywrgx6djpmczgsk1ksc7-libsecret-0.20.5/lib:/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3/lib:/nix/store/xvxaw8q1b4dja27ljmynmc9818aagjz3-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/srnix4hmy888q6z31cdzn8rqxn02bmir-vscode-1.82.3
```
