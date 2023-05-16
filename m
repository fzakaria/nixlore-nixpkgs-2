From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.78.0 -> 1.78.2
Date: Tue, 16 May 2023 20:25:37 +0000
Message-ID: <232296.c1550312523@nixpkgs.nixlore.dev>
In-Reply-To: <232296@nixpkgs.nixlore.dev>
References: <232296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232296#issuecomment-1550312523
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/51031b75y51l5kywr9jpgb65ldzmy0zb-VSCode_1.78.2_linux-x64.tar.gz.drv
  /nix/store/95crv0yrjk4zqd6m30lam32klwx1rqlb-code-url-handler.desktop.drv
  /nix/store/nb6lhh3c3p7drmx8pl8pbja69pnyzwgk-code.desktop.drv
  /nix/store/3d4b2237p0pfg01ia0dzgvvrczaygirl-vscode-1.78.2.drv
these 214 paths will be fetched (81.50 MiB download, 414.67 MiB unpacked):
  /nix/store/821vag0ql6gbzr722lgr7hwrghljvflb-alsa-lib-1.2.8
  /nix/store/fawmbs56hlln3kq5x8g19grmdniqd44r-alsa-lib-1.2.8-dev
  /nix/store/gr6q8bx239sj4kmfwq12a54pikgdvy2r-alsa-topology-conf-1.2.5.1
  /nix/store/9bp2jd6s6dkbgsjf0ip3qdmq43wcwxfr-alsa-ucm-conf-1.2.8
  /nix/store/895w1nfn2119rwmx2815iv2s1p2zhbw2-asar-3.2.0
  /nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0
  /nix/store/v2absyp4xx76m6kvx17zn5jdbxlj2a97-at-spi2-core-2.48.0-dev
  /nix/store/6j1hbhm2jdp7lkqdf35312ls7kf1sz76-attr-2.5.1-bin
  /nix/store/74yq0jvp356x1yazsk5cx7rpjy1jac0p-attr-2.5.1-dev
  /nix/store/7hvrbijmx8sqmf1mw3nvrw9rdnw0lgya-auto-patchelf-hook
  /nix/store/ndginx5x013cgrqx1k4v9hp54rqqlv34-avahi-0.8
  /nix/store/yhw6xjfl2x44nkhn1628nk2q2bgzhb8x-binutils-wrapper-2.40
  /nix/store/791i2gs4y19xvqi4il7gqyn26az0sldm-bzip2-1.0.8-dev
  /nix/store/7izvmjgcd7g6gh9wv3flsv3q6yvchvig-cairo-1.16.0
  /nix/store/48lsy5szyc0mq39sk7qlk7bapknghqwg-cairo-1.16.0-dev
  /nix/store/13nrg5kafhiq4bf8vsppcfxbxrhw9r42-cryptsetup-2.6.1
  /nix/store/i6ka87w3mxgf5qpk8adkhy5jf4irc0hk-cups-2.4.2
  /nix/store/fkpn9k24knwgpy3z6h88p9cljzsw284f-cups-2.4.2-dev
  /nix/store/8j9bjm8sdp006hsgxvm0w2sxpw7sbn9b-cups-2.4.2-lib
  /nix/store/9d3igw7whrghhwndin8yn9n9hw0cp91z-curl-8.0.1
  /nix/store/bgmdjhz8vmqx184nqfhbyz5x1hk5qdwb-curl-8.0.1-bin
  /nix/store/zh1kwrgsi3phxljbbqnzdf1ysnfi9wzz-curl-8.0.1-dev
  /nix/store/iqvfsngkx7gs8ybp870hvcagl2yriryq-curl-8.0.1-man
  /nix/store/w2rxmc5wqlw28r23rrsvl1qwxq3qlhra-dbus-1.14.6
  /nix/store/2h8xjfm2c1wg0v6rmnw07cm5z285sapn-dbus-1.14.6-dev
  /nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib
  /nix/store/9rrq7pyapqcs40y11m1yakhsxdpdfkva-dconf-0.40.0-lib
  /nix/store/3ihdmiglis1vmymfr6ikycimmvpmzsah-dejavu-fonts-minimal-2.37
  /nix/store/l2xx6pgc2p9ljjkdc3dv2fqljfmmxs80-desktop-file-utils-0.26
  /nix/store/wj5zmkpghcbfqs6rqnr17vm92bx6fzpi-die-hook
  /nix/store/phl52mvgik225d586g53jrxs561z4pzc-dns-root-data-2019-01-11
  /nix/store/i6rd6pzq2hmk7v2jilf1w9aga458falb-elfutils-0.189
  /nix/store/hh1l75s66jqfj96g024qdpv83rzylji4-expand-response-params
  /nix/store/sgd6wl38p3x76aspv91imb88jq04j9i5-expat-2.5.0-dev
  /nix/store/9jgszdzsjgl3m3bfwxq39156a9kfhjzh-fontconfig-2.14.0
  /nix/store/xccjsf5xxhsm0hna1wm7qlnhykx9n5rz-fontconfig-2.14.0-bin
  /nix/store/v0g6gyw2bzrxdp69raw4fhjhy2mwg3zi-fontconfig-2.14.0-dev
  /nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib
  /nix/store/4zp9k9pcysbs2hkp5hgzmxdrp0wi95sv-freetype-2.13.0
  /nix/store/dzc1g33bjz113n6yvx1rbj234dc70nah-freetype-2.13.0-dev
  /nix/store/y71fk27w95cczhlvs93a3bapf9fdh7gs-fribidi-1.0.12
  /nix/store/al2s9vpmkb101b82x9ppc0730yv5irqf-fribidi-1.0.12-dev
  /nix/store/qv30brqnidal8cnki4hl8bi8cjl26al8-gdk-pixbuf-2.42.10
  /nix/store/w9cwjmrnqjfh809n7bj0w2pc3xhkxbfi-gdk-pixbuf-2.42.10-dev
  /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2
  /nix/store/bsiz5yk7ixfky0hz43pwx858zr1bglvv-glib-2.76.2-bin
  /nix/store/zhl6wmjjsiclfyy69k37xpc1prswhjmw-glib-2.76.2-dev
  /nix/store/bmwg0rwxzym74sc1rkdqapc5bmhrys9q-glibc-iconv-2.37
  /nix/store/0ssnwyy41aynhav7jr4dz1y01lfzi86f-gmp-with-cxx-6.2.1
  /nix/store/x659jhd70y08f46bgz0cclkjl78652gw-gmp-with-cxx-6.2.1-dev
  /nix/store/2vi32baa2csv7varvsb4mhsh1kqai2ci-gnupg-2.4.0
  /nix/store/m09sbrllwr57vnr6qvz9yv396bxy6aba-gnutls-3.8.0
  /nix/store/p1nsyvvlj6lpaan9xd4bfi8rd422rjzi-gobject-introspection-1.76.1
  /nix/store/1ysv5sqfqc6ilp8zijq47ar7v4jis5pc-graphite2-1.3.14
  /nix/store/i22zrk6yjrs404vn5f2vmw15l5m6s633-gsettings-desktop-schemas-44.0
  /nix/store/yr889rf8a6sbkfifcg8a7qrrgk5d9hx6-gtk+3-3.24.37
  /nix/store/aw4z09cvlpzz24znic2nq1lmfi467l3z-gtk+3-3.24.37-dev
  /nix/store/z07jc8r9x446ihpny3mxby3bvv9h034c-harfbuzz-7.2.0
  /nix/store/1y5y02i5w5mv697vq147y18kzhrqdgmz-harfbuzz-7.2.0-dev
  /nix/store/k6x7rlrhhl8vd86yx9bp2h98kxnj69l4-hwdata-0.370
  /nix/store/f1ri4yr2qa6vjlghzkw6dkr0anac78hg-icu4c-73.1
  /nix/store/23v8n7kcs4cm8xs50da236kq8a910br5-icu4c-73.1-dev
  /nix/store/ah3hvxfp0mp3b74dsnvzk6s8xcjcqdj9-iptables-1.8.9
  /nix/store/8p5bvn23lr4gh83ymx9aq99imn3yd64d-iso-codes-4.11.0
  /nix/store/0cpj3m8gdcy2rl51js914l0xkwg7pjcf-json-c-0.16
  /nix/store/84lp84gkw2ldqfzs9zi36q92a8fbqcv0-json-glib-1.6.6
  /nix/store/6bwwzhz37p4kqzm1dzg2lb96i2iha2sn-libGL-1.6.0
  /nix/store/bk5lpxbpw3545dcdcbv1n5nf33i84k6s-libGL-1.6.0-dev
  /nix/store/v82jw4zj05gxycpq7br3pw0nkmpnx08g-libICE-1.0.10
  /nix/store/69i3cd922yd336m7rqff0k8854vcg2gl-libICE-1.0.10-dev
  /nix/store/3v1j73bdb46jjal42llkgxdabnnadz18-libSM-1.2.3
  /nix/store/3mricza7d14ay9s1lflfgscafswjz45r-libSM-1.2.3-dev
  /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4
  /nix/store/1xsnjfdqb7ha3jmy05nd437v3wmj887s-libX11-1.8.4-dev
  /nix/store/37y0nbz5xhd52hq00xcqf28l98z34z25-libXScrnSaver-1.2.3
  /nix/store/gdrgb1zd8y46a95ly31brsg0xk6yx5b5-libXau-1.0.9
  /nix/store/8hscqbximgna60z9zlwp1991xz5740xp-libXau-1.0.9-dev
  /nix/store/f8rpx1figm29pfzrzvjhbznk6am56cdz-libXcomposite-0.4.5
  /nix/store/clhafyjmvyajbmx7kf661gh2fd7mxip6-libXcomposite-0.4.5-dev
  /nix/store/h13db26bchiqcf1z99g6s0lja1cb0l9y-libXcursor-1.2.0
  /nix/store/qlnd97845qqzz9lmb3xi6ii4b7cf5xvs-libXcursor-1.2.0-dev
  /nix/store/1avxlglsga1764pnskrgdi23s4archf5-libXdamage-1.1.5
  /nix/store/53r7ns52gv69i5fjymk5ghcxfj2w0c07-libXdamage-1.1.5-dev
  /nix/store/0d4xl0xk1g0w41yqyd64jvzbip5lhfig-libXdmcp-1.1.3
  /nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4
  /nix/store/b166iqd0yp2hakz4ablckf6izg7sdisc-libXext-1.3.4-dev
  /nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0
  /nix/store/5zm9x427zvczis1bc67slvvxbg6zcg0z-libXfixes-6.0.0-dev
  /nix/store/diisnf60j23g9xbj4iqymnyn79hwxi5m-libXft-2.3.6
  /nix/store/nhd9pl3fjkjbdq8hkhy1d8fngds91ffa-libXft-2.3.6-dev
  /nix/store/y2hn0i1yj5haw00k94gg94x2b95f7ip3-libXi-1.8
  /nix/store/gwk3dj6vjas00731svpj3pnr7p6z26kc-libXi-1.8-dev
  /nix/store/b3p2jigpdj1r6l6znl031wrxgmsbz5pd-libXinerama-1.1.4
  /nix/store/97m9visxdpfxyb1ppx3k4qgjhygdsa1q-libXinerama-1.1.4-dev
  /nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2
  /nix/store/qbg262axn886y9wkpig25jkpir04zx34-libXrandr-1.5.2-dev
  /nix/store/n4f65a9nc753mysa4jqszbdqwf83xggz-libXrender-0.9.10
  /nix/store/h578wcyrdvwpl2mjcgjhq0mzr9x82n1h-libXrender-0.9.10-dev
  /nix/store/nkzqa71nbzrg2mksc598hnikbldwi6a4-libXtst-1.2.3
  /nix/store/584x45rkkin2i2bazwxba5bk6cahcknm-libXxf86vm-1.1.5
  /nix/store/b5vb2l3g5k8710i7ismjn7l44ylyhgl8-libXxf86vm-1.1.5-dev
  /nix/store/cjqq1hp935wnjzxa2knxkqjhnivvg6qh-libapparmor-3.1.3
  /nix/store/01im8ar99bn67b3n2pp8gys2q33h2l2b-libassuan-2.5.5
  /nix/store/9n7jwjlycnpj9zwcbqq3hddxjdjlciby-libbpf-1.2.0
  /nix/store/f2491jgx58hw39w7nsygcl1v3fqdjv0m-libcap-2.68
  /nix/store/2z7k61vxy9ymbacn3zx2j3kn2p1mgii6-libcap-2.68-dev
  /nix/store/aqfrrbddjkbfrwp28aidhfmds91z0l6s-libcbor-unstable-2023-01-29
  /nix/store/gzzcakpc1cjk9hxzdff6c7sc8nrqqq4j-libdaemon-0.14
  /nix/store/19lyqyck726wg2pvr9j0gch3587mk8s9-libdatrie-2019-12-20-lib
  /nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0
  /nix/store/x1w03r5qj2rjlpn0cpl1ps9pg7cjb9vn-libdeflate-1.18
  /nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115
  /nix/store/1j2y381sy5rjnkq38gab6dwisjh451x8-libdrm-2.4.115-bin
  /nix/store/qi7q5hkzj7rdiwyzyrkzkrnrs8jml30k-libdrm-2.4.115-dev
  /nix/store/iwihad8z8kszy0yhz0qldcnd9hx4k41f-libelf-0.8.13
  /nix/store/ykmmls8lnmf5nwca864b000w93bq9fd0-libepoxy-1.5.10
  /nix/store/nk2nq7a6w9v0njg3krlifp5igmgba05h-libevent-2.1.12
  /nix/store/ddars6g8a8v8nnwf4y2nf9vjb290wqdg-libffi-3.4.4-dev
  /nix/store/rbqi55zhr43vghl4080q2l0bgwg1yh0g-libfido2-1.13.0
  /nix/store/hlazjna99gpav0skpmclab9z5ywkxwx7-libgcrypt-1.10.2
  /nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0
  /nix/store/syfid5mrc3w354m9dpsknhkz80c7a7pm-libglvnd-1.6.0-dev
  /nix/store/mgqqvnpvh8b9zm7ccilxwharnbmbc1xa-libgpg-error-1.47
  /nix/store/x84lpk5dfbq8nmj3k4p6259qm68g54pk-libgpg-error-1.47-dev
  /nix/store/756zjmk5r6qpfsxd739x20k8xfyzxcwd-libjpeg-turbo-2.1.5.1
  /nix/store/8jqv1js4xfwrsgcyc3dylarkx321yfkz-libjpeg-turbo-2.1.5.1-bin
  /nix/store/vrrdf78lx9ak6xyqnphlc9mv5723qj0c-libjpeg-turbo-2.1.5.1-dev
  /nix/store/ldx1rd2rri3aq8a3z0mn2z2n29z5d2fv-libkrb5-1.20.1
  /nix/store/7hfixryp72xj2k8w7lh2yxbl4daxb8qk-libkrb5-1.20.1-dev
  /nix/store/24vqavqksbxhv7x0rmgb0h4035n37mc8-libmicrohttpd-0.9.71
  /nix/store/fh48h5qxsydqp7gdmcz6ibqaq85vw9cv-libmnl-1.0.5
  /nix/store/wrir65h2zmq6jr0shlw9llsqzsik0rzi-libnetfilter_conntrack-1.0.9
  /nix/store/9lwyyxxqkwya33pq29hjs9f8pjfgch3g-libnfnetlink-1.0.2
  /nix/store/wnana43hl86gzr3df1b1xh2rhrzhz772-libnftnl-1.2.5
  /nix/store/9c6km4bfy3zigg39xy8nf1jy1bf6gh8b-libnl-3.7.0
  /nix/store/ixkv8gr2rzndzh7hrvgny27di9drnm54-libnotify-0.8.2
  /nix/store/mpwl0qq9bdj9bahykj19qhyyacbwd3m6-libnotify-0.8.2-dev
  /nix/store/p8x30s4csrl774asnr51j59lxjpkbwl1-libpaper-1.1.28
  /nix/store/6kmiilv2nc6dixfmga7ij84jjzlm7zwb-libpcap-1.10.4
  /nix/store/y3yivmqpacyf52nqzd55rm3jkscg16nf-libpciaccess-0.16
  /nix/store/yszpxj5q3j8lfxw3df0q0k2c4zmfgyg1-libpng-apng-1.6.39
  /nix/store/bw6xcpqzfw3n7zfz7g0cpqgx2y2lac9j-libpng-apng-1.6.39-dev
  /nix/store/7bha7gps9hw2kdpjz1lmryxfgrhx94h2-libpsl-0.21.2
  /nix/store/5pszvfqwnhnxn3hvk2rsvvdb7k9czys6-librsvg-2.55.1
  /nix/store/npganxfm3ajx3bmm74sk4way4cfwhdj5-librsvg-2.55.1-dev
  /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5
  /nix/store/6dlgwmy1bski6b35x4zqzchwq66b64vj-libsecret-0.20.5-dev
  /nix/store/sphg9frvnnj1rr1ddvdaq4j3pxjia2dc-libselinux-3.3
  /nix/store/kzbnsg1q8l7s898z5v5r5274xf3bzqlw-libsoup-2.74.3
  /nix/store/ydnv64bbj04kj76qgy4x4dzcb61iq2kq-libsoup-3.4.2
  /nix/store/cqjxybjl95gbb06prh62ps40dd4z5fc7-libssh2-1.10.0
  /nix/store/lpbwvqyd0y8yxy2nqh9smh3yk3nyva4x-libssh2-1.10.0-dev
  /nix/store/fgnpvw1kx5faqh62w848f0m6290hd384-libtasn1-4.19.0
  /nix/store/6jj62vfl8vj60n2wijv55aqfphhqwfs5-libthai-0.1.29
  /nix/store/0kzn589a8p6mkdziasxnd9089wpyyf7i-libtiff-4.5.0
  /nix/store/mjp2kyzs4bhwgldm1y3fw8c1lriwk2jh-libtiff-4.5.0-bin
  /nix/store/gy1z8sxb7n40cqb7l55knr2f54asyhk4-libtiff-4.5.0-dev
  /nix/store/sh4175nh74gjh9428iwy6k9qsq9k14im-libusb-1.0.26
  /nix/store/z50qhq83gvirwrmj5c3znjd8qi7jgldl-libuv-1.44.2
  /nix/store/9kr7sy7ppa8684njn2hyybby8wg13m3z-libuv-1.44.2-dev
  /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14
  /nix/store/ghcdp347rd8c9gv55z71ghhihdcmzgbk-libxcb-1.14-dev
  /nix/store/p82p6zkizrd4h798hr8k3wlnnnfczfxb-libxkbcommon-1.5.0
  /nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0
  /nix/store/x5rdw51ynsy5id6n9qkjdidlcrmy942g-libxkbfile-1.1.0-dev
  /nix/store/1sbyv1g55920190897a5c7ns326dr6jl-libxshmfence-1.3
  /nix/store/xg4dnkk926q6gm8l1vvk3r8zrwc23pgy-libxshmfence-1.3-dev
  /nix/store/662wjb46922nxg9ls50akmhgdh9ldmfz-lvm2-2.03.21-lib
  /nix/store/j7ch0sr0mvf94qyrb2r94q4hmbbrzvlj-make-shell-wrapper-hook
  /nix/store/15qxwk046yvyb8gblgl3nir9bhkckmgs-mesa-23.0.3
  /nix/store/lf4r7dvp8zddf36q5sw9bv5p9696pwvr-mesa-23.0.3-dev
  /nix/store/7f1l65d7l3r35zjh2dxvwd3bm6cs3mg3-mirrors-list
  /nix/store/lb0qxyril8dcc8qdr5b6hmjvpaxh0lyq-nettle-3.8.1
  /nix/store/c98j119niy3zj7jwc7hyci7g73ib5cmg-nghttp2-1.51.0
  /nix/store/dbqjwmx80qip1y3kybs37y1bvswk6b9b-nghttp2-1.51.0-bin
  /nix/store/j9p20v4iyxn0alg6d53lb49y849f6509-nghttp2-1.51.0-dev
  /nix/store/23iby5zhqy16nxf7xck5cr4lmczjswia-nghttp2-1.51.0-lib
  /nix/store/6aphgr19pzc8v416zaf6vbs7r9jsbajp-nodejs-18.16.0
  /nix/store/zddf0a4c9qi6zzm8dc9k4jdhx3jjm6nd-npth-1.6
  /nix/store/b1m8z2ycsw3nvq7v918i8pcv4vmazkxd-nspr-4.35
  /nix/store/as7bkjz2fjl7869p2zc4496na7isycbf-nspr-4.35-dev
  /nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4
  /nix/store/0gy2iw3r6w44m6ywh3z27hdnp80jbzv1-nss-3.79.4-dev
  /nix/store/i7br3b5483kgiy6a8bysq7akphq2zdq3-openssl-3.0.8
  /nix/store/72zi77pc6l9id6icm4fcdlzzmlcra9cq-openssl-3.0.8-bin
  /nix/store/g3sny5kpbxwrm87a9cxm6zam0872m5s1-openssl-3.0.8-dev
  /nix/store/ml8gfrkqm2ircpr0h7xzkjvz897p55pl-p11-kit-0.24.1
  /nix/store/32cl5fvyg4gl43y9wyvvj6a8pg89d6sz-pango-1.50.14
  /nix/store/g5dcv0gd6vmmma0c82dkwkqnnw29d4zk-pango-1.50.14-bin
  /nix/store/7axyaz2kf7g14h8mynzhjdki9jb7v50p-pango-1.50.14-dev
  /nix/store/0fpm05grjpjrbgbpca0r20jwjsa5i60p-pcsclite-1.9.5
  /nix/store/fiy6bw01a3wcapbrhadn4zmlf4hqnkc7-pixman-0.42.2
  /nix/store/hqmlrpcvnc74608p3vj5mg6wzf2s4knc-publicsuffix-list-unstable-2023-02-16
  /nix/store/rdfhcayh6d1932n54fmiyi2p5zml5ak3-python3-3.10.11-env
  /nix/store/1xhmgh7s5qjf585mjyydc5r1z6z9w8ad-python3.10-pyelftools-0.29
  /nix/store/fc8mligpdn5f6g787agmlb2wz81k7dva-shared-mime-info-2.2
  /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3
  /nix/store/82nk1z26fizmkid72xzdd5mshmsmlv12-systemd-253.3-dev
  /nix/store/siqfxbmz5kv856xn0a4997j9x4sjll27-tpm2-tss-3.2.0
  /nix/store/vbav9yp30z4yxcg60hp0ay5r9phbf4dl-tracker-3.5.1
  /nix/store/l8vcskn34fwvij8myc3a2bb94aa532vd-unbound-1.17.1-lib
  /nix/store/7sxa7xkfysx814w7nzdqid3n14rrl404-unzip-6.0
  /nix/store/qj9g038n2qxw3q66a3sfawdcn56z02d0-util-linux-minimal-2.38.1
  /nix/store/szg6bamd6lchcdkvlrl8mzzyf4xdgvh6-util-linux-minimal-2.38.1-dev
  /nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0
  /nix/store/607zvqgzbi8d5jqhhjypx4d7gbdvjgyf-wayland-1.22.0-bin
  /nix/store/7vgki8vzrlmp7ac4jwr2wf3pwzz8vvr0-wayland-1.22.0-dev
  /nix/store/50wm6rhy9f2qh05hhmf1b8jc4yba0vgx-wayland-protocols-1.31
  /nix/store/1z03sav1vdb398qhdxl10glzjfvamaza-wrap-gapps-hook
  /nix/store/f7h0vj9wxhfw95vdi7r4lgbg8wz4ir73-xcb-util-0.4.1
  /nix/store/ykbzmsbj9pqd5p627kknkqa2wjcl77d0-xcb-util-0.4.1-dev
  /nix/store/10yxc0fwgr5hfpx3fhj8mdcag2czzf4i-xkeyboard-config-2.33
  /nix/store/x5bim40wygc2847f3fz2c7g93p9c9fc2-xorgproto-2021.5
  /nix/store/4mi9v4aqa732fbh3f2gy254r8zw9d8d2-xz-5.4.3-dev
copying path '/nix/store/3ihdmiglis1vmymfr6ikycimmvpmzsah-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/i22zrk6yjrs404vn5f2vmw15l5m6s633-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gr6q8bx239sj4kmfwq12a54pikgdvy2r-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9bp2jd6s6dkbgsjf0ip3qdmq43wcwxfr-alsa-ucm-conf-1.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/6j1hbhm2jdp7lkqdf35312ls7kf1sz76-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/821vag0ql6gbzr722lgr7hwrghljvflb-alsa-lib-1.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/74yq0jvp356x1yazsk5cx7rpjy1jac0p-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/791i2gs4y19xvqi4il7gqyn26az0sldm-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iqvfsngkx7gs8ybp870hvcagl2yriryq-curl-8.0.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/wj5zmkpghcbfqs6rqnr17vm92bx6fzpi-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/phl52mvgik225d586g53jrxs561z4pzc-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/i6rd6pzq2hmk7v2jilf1w9aga458falb-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/fawmbs56hlln3kq5x8g19grmdniqd44r-alsa-lib-1.2.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hh1l75s66jqfj96g024qdpv83rzylji4-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/sgd6wl38p3x76aspv91imb88jq04j9i5-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yhw6xjfl2x44nkhn1628nk2q2bgzhb8x-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/9jgszdzsjgl3m3bfwxq39156a9kfhjzh-fontconfig-2.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y71fk27w95cczhlvs93a3bapf9fdh7gs-fribidi-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/bmwg0rwxzym74sc1rkdqapc5bmhrys9q-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/al2s9vpmkb101b82x9ppc0730yv5irqf-fribidi-1.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0ssnwyy41aynhav7jr4dz1y01lfzi86f-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1ysv5sqfqc6ilp8zijq47ar7v4jis5pc-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/k6x7rlrhhl8vd86yx9bp2h98kxnj69l4-hwdata-0.370' from 'https://cache.nixos.org'...
copying path '/nix/store/x659jhd70y08f46bgz0cclkjl78652gw-gmp-with-cxx-6.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f1ri4yr2qa6vjlghzkw6dkr0anac78hg-icu4c-73.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8p5bvn23lr4gh83ymx9aq99imn3yd64d-iso-codes-4.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0cpj3m8gdcy2rl51js914l0xkwg7pjcf-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/23v8n7kcs4cm8xs50da236kq8a910br5-icu4c-73.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v82jw4zj05gxycpq7br3pw0nkmpnx08g-libICE-1.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/gdrgb1zd8y46a95ly31brsg0xk6yx5b5-libXau-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/69i3cd922yd336m7rqff0k8854vcg2gl-libICE-1.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3v1j73bdb46jjal42llkgxdabnnadz18-libSM-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/0d4xl0xk1g0w41yqyd64jvzbip5lhfig-libXdmcp-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cjqq1hp935wnjzxa2knxkqjhnivvg6qh-libapparmor-3.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3mricza7d14ay9s1lflfgscafswjz45r-libSM-1.2.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9n7jwjlycnpj9zwcbqq3hddxjdjlciby-libbpf-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f2491jgx58hw39w7nsygcl1v3fqdjv0m-libcap-2.68' from 'https://cache.nixos.org'...
copying path '/nix/store/aqfrrbddjkbfrwp28aidhfmds91z0l6s-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/2z7k61vxy9ymbacn3zx2j3kn2p1mgii6-libcap-2.68-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gzzcakpc1cjk9hxzdff6c7sc8nrqqq4j-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/19lyqyck726wg2pvr9j0gch3587mk8s9-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/x1w03r5qj2rjlpn0cpl1ps9pg7cjb9vn-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/iwihad8z8kszy0yhz0qldcnd9hx4k41f-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/nk2nq7a6w9v0njg3krlifp5igmgba05h-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/ddars6g8a8v8nnwf4y2nf9vjb290wqdg-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mgqqvnpvh8b9zm7ccilxwharnbmbc1xa-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/756zjmk5r6qpfsxd739x20k8xfyzxcwd-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ldx1rd2rri3aq8a3z0mn2z2n29z5d2fv-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/01im8ar99bn67b3n2pp8gys2q33h2l2b-libassuan-2.5.5' from 'https://cache.nixos.org'...
copying path '/nix/store/hlazjna99gpav0skpmclab9z5ywkxwx7-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/x84lpk5dfbq8nmj3k4p6259qm68g54pk-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8jqv1js4xfwrsgcyc3dylarkx321yfkz-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7hfixryp72xj2k8w7lh2yxbl4daxb8qk-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fh48h5qxsydqp7gdmcz6ibqaq85vw9cv-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/vrrdf78lx9ak6xyqnphlc9mv5723qj0c-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9lwyyxxqkwya33pq29hjs9f8pjfgch3g-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wnana43hl86gzr3df1b1xh2rhrzhz772-libnftnl-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/9c6km4bfy3zigg39xy8nf1jy1bf6gh8b-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wrir65h2zmq6jr0shlw9llsqzsik0rzi-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/p8x30s4csrl774asnr51j59lxjpkbwl1-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/y3yivmqpacyf52nqzd55rm3jkscg16nf-libpciaccess-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/yszpxj5q3j8lfxw3df0q0k2c4zmfgyg1-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/6kmiilv2nc6dixfmga7ij84jjzlm7zwb-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/4zp9k9pcysbs2hkp5hgzmxdrp0wi95sv-freetype-2.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1j2y381sy5rjnkq38gab6dwisjh451x8-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ah3hvxfp0mp3b74dsnvzk6s8xcjcqdj9-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/qi7q5hkzj7rdiwyzyrkzkrnrs8jml30k-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bw6xcpqzfw3n7zfz7g0cpqgx2y2lac9j-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xccjsf5xxhsm0hna1wm7qlnhykx9n5rz-fontconfig-2.14.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/sphg9frvnnj1rr1ddvdaq4j3pxjia2dc-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/dzc1g33bjz113n6yvx1rbj234dc70nah-freetype-2.13.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fgnpvw1kx5faqh62w848f0m6290hd384-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2' from 'https://cache.nixos.org'...
copying path '/nix/store/v0g6gyw2bzrxdp69raw4fhjhy2mwg3zi-fontconfig-2.14.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6jj62vfl8vj60n2wijv55aqfphhqwfs5-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/0kzn589a8p6mkdziasxnd9089wpyyf7i-libtiff-4.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sh4175nh74gjh9428iwy6k9qsq9k14im-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/mjp2kyzs4bhwgldm1y3fw8c1lriwk2jh-libtiff-4.5.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/z50qhq83gvirwrmj5c3znjd8qi7jgldl-libuv-1.44.2' from 'https://cache.nixos.org'...
copying path '/nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/9kr7sy7ppa8684njn2hyybby8wg13m3z-libuv-1.44.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ghcdp347rd8c9gv55z71ghhihdcmzgbk-libxcb-1.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9rrq7pyapqcs40y11m1yakhsxdpdfkva-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/l2xx6pgc2p9ljjkdc3dv2fqljfmmxs80-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/qv30brqnidal8cnki4hl8bi8cjl26al8-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bsiz5yk7ixfky0hz43pwx858zr1bglvv-glib-2.76.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ndginx5x013cgrqx1k4v9hp54rqqlv34-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/w2rxmc5wqlw28r23rrsvl1qwxq3qlhra-dbus-1.14.6' from 'https://cache.nixos.org'...
copying path '/nix/store/zhl6wmjjsiclfyy69k37xpc1prswhjmw-glib-2.76.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2h8xjfm2c1wg0v6rmnw07cm5z285sapn-dbus-1.14.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z07jc8r9x446ihpny3mxby3bvv9h034c-harfbuzz-7.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/84lp84gkw2ldqfzs9zi36q92a8fbqcv0-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/f8rpx1figm29pfzrzvjhbznk6am56cdz-libXcomposite-0.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1y5y02i5w5mv697vq147y18kzhrqdgmz-harfbuzz-7.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/37y0nbz5xhd52hq00xcqf28l98z34z25-libXScrnSaver-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/1avxlglsga1764pnskrgdi23s4archf5-libXdamage-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5zm9x427zvczis1bc67slvvxbg6zcg0z-libXfixes-6.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y2hn0i1yj5haw00k94gg94x2b95f7ip3-libXi-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/b3p2jigpdj1r6l6znl031wrxgmsbz5pd-libXinerama-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/clhafyjmvyajbmx7kf661gh2fd7mxip6-libXcomposite-0.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/53r7ns52gv69i5fjymk5ghcxfj2w0c07-libXdamage-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/97m9visxdpfxyb1ppx3k4qgjhygdsa1q-libXinerama-1.1.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n4f65a9nc753mysa4jqszbdqwf83xggz-libXrender-0.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/nkzqa71nbzrg2mksc598hnikbldwi6a4-libXtst-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/584x45rkkin2i2bazwxba5bk6cahcknm-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/h13db26bchiqcf1z99g6s0lja1cb0l9y-libXcursor-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/diisnf60j23g9xbj4iqymnyn79hwxi5m-libXft-2.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qlnd97845qqzz9lmb3xi6ii4b7cf5xvs-libXcursor-1.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b5vb2l3g5k8710i7ismjn7l44ylyhgl8-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ixkv8gr2rzndzh7hrvgny27di9drnm54-libnotify-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6bwwzhz37p4kqzm1dzg2lb96i2iha2sn-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/syfid5mrc3w354m9dpsknhkz80c7a7pm-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6dlgwmy1bski6b35x4zqzchwq66b64vj-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ykmmls8lnmf5nwca864b000w93bq9fd0-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/x5rdw51ynsy5id6n9qkjdidlcrmy942g-libxkbfile-1.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bk5lpxbpw3545dcdcbv1n5nf33i84k6s-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1sbyv1g55920190897a5c7ns326dr6jl-libxshmfence-1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/662wjb46922nxg9ls50akmhgdh9ldmfz-lvm2-2.03.21-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/j7ch0sr0mvf94qyrb2r94q4hmbbrzvlj-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7f1l65d7l3r35zjh2dxvwd3bm6cs3mg3-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/13nrg5kafhiq4bf8vsppcfxbxrhw9r42-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lb0qxyril8dcc8qdr5b6hmjvpaxh0lyq-nettle-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c98j119niy3zj7jwc7hyci7g73ib5cmg-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dbqjwmx80qip1y3kybs37y1bvswk6b9b-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/23iby5zhqy16nxf7xck5cr4lmczjswia-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/6aphgr19pzc8v416zaf6vbs7r9jsbajp-nodejs-18.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zddf0a4c9qi6zzm8dc9k4jdhx3jjm6nd-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/j9p20v4iyxn0alg6d53lb49y849f6509-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2vi32baa2csv7varvsb4mhsh1kqai2ci-gnupg-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b1m8z2ycsw3nvq7v918i8pcv4vmazkxd-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/i7br3b5483kgiy6a8bysq7akphq2zdq3-openssl-3.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/as7bkjz2fjl7869p2zc4496na7isycbf-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cqjxybjl95gbb06prh62ps40dd4z5fc7-libssh2-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/895w1nfn2119rwmx2815iv2s1p2zhbw2-asar-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9d3igw7whrghhwndin8yn9n9hw0cp91z-curl-8.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lpbwvqyd0y8yxy2nqh9smh3yk3nyva4x-libssh2-1.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bgmdjhz8vmqx184nqfhbyz5x1hk5qdwb-curl-8.0.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/72zi77pc6l9id6icm4fcdlzzmlcra9cq-openssl-3.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ml8gfrkqm2ircpr0h7xzkjvz897p55pl-p11-kit-0.24.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0fpm05grjpjrbgbpca0r20jwjsa5i60p-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/g3sny5kpbxwrm87a9cxm6zam0872m5s1-openssl-3.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rbqi55zhr43vghl4080q2l0bgwg1yh0g-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zh1kwrgsi3phxljbbqnzdf1ysnfi9wzz-curl-8.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fiy6bw01a3wcapbrhadn4zmlf4hqnkc7-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hqmlrpcvnc74608p3vj5mg6wzf2s4knc-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/7izvmjgcd7g6gh9wv3flsv3q6yvchvig-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7bha7gps9hw2kdpjz1lmryxfgrhx94h2-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0gy2iw3r6w44m6ywh3z27hdnp80jbzv1-nss-3.79.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kzbnsg1q8l7s898z5v5r5274xf3bzqlw-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ydnv64bbj04kj76qgy4x4dzcb61iq2kq-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p1nsyvvlj6lpaan9xd4bfi8rd422rjzi-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/32cl5fvyg4gl43y9wyvvj6a8pg89d6sz-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/1xhmgh7s5qjf585mjyydc5r1z6z9w8ad-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/5pszvfqwnhnxn3hvk2rsvvdb7k9czys6-librsvg-2.55.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g5dcv0gd6vmmma0c82dkwkqnnw29d4zk-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rdfhcayh6d1932n54fmiyi2p5zml5ak3-python3-3.10.11-env' from 'https://cache.nixos.org'...
copying path '/nix/store/fc8mligpdn5f6g787agmlb2wz81k7dva-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7hvrbijmx8sqmf1mw3nvrw9rdnw0lgya-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/siqfxbmz5kv856xn0a4997j9x4sjll27-tpm2-tss-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vbav9yp30z4yxcg60hp0ay5r9phbf4dl-tracker-3.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l8vcskn34fwvij8myc3a2bb94aa532vd-unbound-1.17.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7sxa7xkfysx814w7nzdqid3n14rrl404-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m09sbrllwr57vnr6qvz9yv396bxy6aba-gnutls-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qj9g038n2qxw3q66a3sfawdcn56z02d0-util-linux-minimal-2.38.1' from 'https://cache.nixos.org'...
copying path '/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/szg6bamd6lchcdkvlrl8mzzyf4xdgvh6-util-linux-minimal-2.38.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/15qxwk046yvyb8gblgl3nir9bhkckmgs-mesa-23.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/607zvqgzbi8d5jqhhjypx4d7gbdvjgyf-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lf4r7dvp8zddf36q5sw9bv5p9696pwvr-mesa-23.0.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7vgki8vzrlmp7ac4jwr2wf3pwzz8vvr0-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/50wm6rhy9f2qh05hhmf1b8jc4yba0vgx-wayland-protocols-1.31' from 'https://cache.nixos.org'...
copying path '/nix/store/8j9bjm8sdp006hsgxvm0w2sxpw7sbn9b-cups-2.4.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/24vqavqksbxhv7x0rmgb0h4035n37mc8-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/f7h0vj9wxhfw95vdi7r4lgbg8wz4ir73-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ykbzmsbj9pqd5p627kknkqa2wjcl77d0-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i6ka87w3mxgf5qpk8adkhy5jf4irc0hk-cups-2.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/10yxc0fwgr5hfpx3fhj8mdcag2czzf4i-xkeyboard-config-2.33' from 'https://cache.nixos.org'...
copying path '/nix/store/fkpn9k24knwgpy3z6h88p9cljzsw284f-cups-2.4.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/82nk1z26fizmkid72xzdd5mshmsmlv12-systemd-253.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v2absyp4xx76m6kvx17zn5jdbxlj2a97-at-spi2-core-2.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x5bim40wygc2847f3fz2c7g93p9c9fc2-xorgproto-2021.5' from 'https://cache.nixos.org'...
copying path '/nix/store/p82p6zkizrd4h798hr8k3wlnnnfczfxb-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4mi9v4aqa732fbh3f2gy254r8zw9d8d2-xz-5.4.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yr889rf8a6sbkfifcg8a7qrrgk5d9hx6-gtk+3-3.24.37' from 'https://cache.nixos.org'...
copying path '/nix/store/1xsnjfdqb7ha3jmy05nd437v3wmj887s-libX11-1.8.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8hscqbximgna60z9zlwp1991xz5740xp-libXau-1.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h578wcyrdvwpl2mjcgjhq0mzr9x82n1h-libXrender-0.9.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b166iqd0yp2hakz4ablckf6izg7sdisc-libXext-1.3.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nhd9pl3fjkjbdq8hkhy1d8fngds91ffa-libXft-2.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/48lsy5szyc0mq39sk7qlk7bapknghqwg-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gwk3dj6vjas00731svpj3pnr7p6z26kc-libXi-1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qbg262axn886y9wkpig25jkpir04zx34-libXrandr-1.5.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gy1z8sxb7n40cqb7l55knr2f54asyhk4-libtiff-4.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xg4dnkk926q6gm8l1vvk3r8zrwc23pgy-libxshmfence-1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w9cwjmrnqjfh809n7bj0w2pc3xhkxbfi-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7axyaz2kf7g14h8mynzhjdki9jb7v50p-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mpwl0qq9bdj9bahykj19qhyyacbwd3m6-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/npganxfm3ajx3bmm74sk4way4cfwhdj5-librsvg-2.55.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/51031b75y51l5kywr9jpgb65ldzmy0zb-VSCode_1.78.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/aw4z09cvlpzz24znic2nq1lmfi467l3z-gtk+3-3.24.37-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1z03sav1vdb398qhdxl10glzjfvamaza-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/95crv0yrjk4zqd6m30lam32klwx1rqlb-code-url-handler.desktop.drv'...

trying https://update.code.visualstudio.com/1.78.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
/nix/store/rbfwfr3k4bdpvszv8kbpmsjkgayzwn8p-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
building '/nix/store/nb6lhh3c3p7drmx8pl8pbja69pnyzwgk-code.desktop.drv'...
/nix/store/35bs0iqc5p4hjaphjmwlbk8kd2kq45zg-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
100   134  100   134    0     0    446      0 --:--:-- --:--:-- --:--:--   448
100  128M  100  128M    0     0   115M      0  0:00:01  0:00:01 --:--:--  170M
building '/nix/store/3d4b2237p0pfg01ia0dzgvvrczaygirl-vscode-1.78.2.drv'...
unpacking sources
unpacking source archive /nix/store/bam93mbc9hpvj371hiw6v31nz03dy68g-VSCode_1.78.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1683730039 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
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
Wrapping program '/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libGLESv2.so
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libEGL.so
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/ripgrep/bin/rg
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/vscode-encrypt/build/Release/vscode-encrypt-native.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libffmpeg.so
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libvulkan.so.1
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/chrome-sandbox
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/code
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/chrome_crashpad_handler
checking for references to /build/ in /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2...
patching script interpreter paths in /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/vscode-encrypt/getOpenSSL.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash"
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/7sxa7xkfysx814w7nzdqid3n14rrl404-unzip-6.0/lib'),
          PosixPath('/nix/store/7hvrbijmx8sqmf1mw3nvrw9rdnw0lgya-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/yhw6xjfl2x44nkhn1628nk2q2bgzhb8x-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/895w1nfn2119rwmx2815iv2s1p2zhbw2-asar-3.2.0/lib'),
          PosixPath('/nix/store/1z03sav1vdb398qhdxl10glzjfvamaza-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/j7ch0sr0mvf94qyrb2r94q4hmbbrzvlj-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/wj5zmkpghcbfqs6rqnr17vm92bx6fzpi-die-hook/lib'),
          PosixPath('/nix/store/aw4z09cvlpzz24znic2nq1lmfi467l3z-gtk+3-3.24.37-dev/lib'),
          PosixPath('/nix/store/v2absyp4xx76m6kvx17zn5jdbxlj2a97-at-spi2-core-2.48.0-dev/lib'),
          PosixPath('/nix/store/2h8xjfm2c1wg0v6rmnw07cm5z285sapn-dbus-1.14.6-dev/lib'),
          PosixPath('/nix/store/sgd6wl38p3x76aspv91imb88jq04j9i5-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/r8dlmcy5a93qxdgsvsywbg3s51fwyvwi-expat-2.5.0/lib'),
          PosixPath('/nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib/lib'),
          PosixPath('/nix/store/w2rxmc5wqlw28r23rrsvl1qwxq3qlhra-dbus-1.14.6/lib'),
          PosixPath('/nix/store/zhl6wmjjsiclfyy69k37xpc1prswhjmw-glib-2.76.2-dev/lib'),
          PosixPath('/nix/store/qwmhvny4in8134s96ssfy92w5acbwc4c-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib'),
          PosixPath('/nix/store/ddars6g8a8v8nnwf4y2nf9vjb290wqdg-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/mnq0hqsqivdbaqzmzc287l0z9zw8dp15-libffi-3.4.4/lib'),
          PosixPath('/nix/store/pm2xahw7akyr54z9n9pp5w4fkpf56466-gettext-0.21/lib'),
          PosixPath('/nix/store/bmwg0rwxzym74sc1rkdqapc5bmhrys9q-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/bsiz5yk7ixfky0hz43pwx858zr1bglvv-glib-2.76.2-bin/lib'),
          PosixPath('/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib'),
          PosixPath('/nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0/lib'),
          PosixPath('/nix/store/48lsy5szyc0mq39sk7qlk7bapknghqwg-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/v0g6gyw2bzrxdp69raw4fhjhy2mwg3zi-fontconfig-2.14.0-dev/lib'),
          PosixPath('/nix/store/dzc1g33bjz113n6yvx1rbj234dc70nah-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/791i2gs4y19xvqi4il7gqyn26az0sldm-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/hd573q7097cxj5q29pnc3z0rvakz7ga3-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/wqpb61g795dxhbiqkrni5lnpwpdglq2j-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/cvmxdaa0kx3w6gg819kqiqm3hcslak3j-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/81mmv1ap9pf655c8zxi4dxl0xv3jv5rj-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/f15rvn9j4g93b2gd5jvhrszargl0j007-brotli-1.0.9/lib'),
          PosixPath('/nix/store/bw6xcpqzfw3n7zfz7g0cpqgx2y2lac9j-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/yszpxj5q3j8lfxw3df0q0k2c4zmfgyg1-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/4zp9k9pcysbs2hkp5hgzmxdrp0wi95sv-freetype-2.13.0/lib'),
          PosixPath('/nix/store/xccjsf5xxhsm0hna1wm7qlnhykx9n5rz-fontconfig-2.14.0-bin/lib'),
          PosixPath('/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib'),
          PosixPath('/nix/store/fiy6bw01a3wcapbrhadn4zmlf4hqnkc7-pixman-0.42.2/lib'),
          PosixPath('/nix/store/b166iqd0yp2hakz4ablckf6izg7sdisc-libXext-1.3.4-dev/lib'),
          PosixPath('/nix/store/x5bim40wygc2847f3fz2c7g93p9c9fc2-xorgproto-2021.5/lib'),
          PosixPath('/nix/store/8hscqbximgna60z9zlwp1991xz5740xp-libXau-1.0.9-dev/lib'),
          PosixPath('/nix/store/gdrgb1zd8y46a95ly31brsg0xk6yx5b5-libXau-1.0.9/lib'),
          PosixPath('/nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib'),
          PosixPath('/nix/store/h578wcyrdvwpl2mjcgjhq0mzr9x82n1h-libXrender-0.9.10-dev/lib'),
          PosixPath('/nix/store/1xsnjfdqb7ha3jmy05nd437v3wmj887s-libX11-1.8.4-dev/lib'),
          PosixPath('/nix/store/ghcdp347rd8c9gv55z71ghhihdcmzgbk-libxcb-1.14-dev/lib'),
          PosixPath('/nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib'),
          PosixPath('/nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib'),
          PosixPath('/nix/store/n4f65a9nc753mysa4jqszbdqwf83xggz-libXrender-0.9.10/lib'),
          PosixPath('/nix/store/ykbzmsbj9pqd5p627kknkqa2wjcl77d0-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/f7h0vj9wxhfw95vdi7r4lgbg8wz4ir73-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/bk5lpxbpw3545dcdcbv1n5nf33i84k6s-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/6bwwzhz37p4kqzm1dzg2lb96i2iha2sn-libGL-1.6.0/lib'),
          PosixPath('/nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/syfid5mrc3w354m9dpsknhkz80c7a7pm-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/7izvmjgcd7g6gh9wv3flsv3q6yvchvig-cairo-1.16.0/lib'),
          PosixPath('/nix/store/al2s9vpmkb101b82x9ppc0730yv5irqf-fribidi-1.0.12-dev/lib'),
          PosixPath('/nix/store/y71fk27w95cczhlvs93a3bapf9fdh7gs-fribidi-1.0.12/lib'),
          PosixPath('/nix/store/w9cwjmrnqjfh809n7bj0w2pc3xhkxbfi-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/gy1z8sxb7n40cqb7l55knr2f54asyhk4-libtiff-4.5.0-dev/lib'),
          PosixPath('/nix/store/x1w03r5qj2rjlpn0cpl1ps9pg7cjb9vn-libdeflate-1.18/lib'),
          PosixPath('/nix/store/vrrdf78lx9ak6xyqnphlc9mv5723qj0c-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/8jqv1js4xfwrsgcyc3dylarkx321yfkz-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/756zjmk5r6qpfsxd739x20k8xfyzxcwd-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/4mi9v4aqa732fbh3f2gy254r8zw9d8d2-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/8xjzmhw6hgqmynb5f1v7aw2lvafij405-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/1cyi24kkmqr18h3k5s709mwsxcr5ipnp-xz-5.4.3/lib'),
          PosixPath('/nix/store/mjp2kyzs4bhwgldm1y3fw8c1lriwk2jh-libtiff-4.5.0-bin/lib'),
          PosixPath('/nix/store/0kzn589a8p6mkdziasxnd9089wpyyf7i-libtiff-4.5.0/lib'),
          PosixPath('/nix/store/qv30brqnidal8cnki4hl8bi8cjl26al8-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/i22zrk6yjrs404vn5f2vmw15l5m6s633-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/69i3cd922yd336m7rqff0k8854vcg2gl-libICE-1.0.10-dev/lib'),
          PosixPath('/nix/store/v82jw4zj05gxycpq7br3pw0nkmpnx08g-libICE-1.0.10/lib'),
          PosixPath('/nix/store/3mricza7d14ay9s1lflfgscafswjz45r-libSM-1.2.3-dev/lib'),
          PosixPath('/nix/store/3v1j73bdb46jjal42llkgxdabnnadz18-libSM-1.2.3/lib'),
          PosixPath('/nix/store/clhafyjmvyajbmx7kf661gh2fd7mxip6-libXcomposite-0.4.5-dev/lib'),
          PosixPath('/nix/store/5zm9x427zvczis1bc67slvvxbg6zcg0z-libXfixes-6.0.0-dev/lib'),
          PosixPath('/nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0/lib'),
          PosixPath('/nix/store/f8rpx1figm29pfzrzvjhbznk6am56cdz-libXcomposite-0.4.5/lib'),
          PosixPath('/nix/store/qlnd97845qqzz9lmb3xi6ii4b7cf5xvs-libXcursor-1.2.0-dev/lib'),
          PosixPath('/nix/store/h13db26bchiqcf1z99g6s0lja1cb0l9y-libXcursor-1.2.0/lib'),
          PosixPath('/nix/store/53r7ns52gv69i5fjymk5ghcxfj2w0c07-libXdamage-1.1.5-dev/lib'),
          PosixPath('/nix/store/1avxlglsga1764pnskrgdi23s4archf5-libXdamage-1.1.5/lib'),
          PosixPath('/nix/store/gwk3dj6vjas00731svpj3pnr7p6z26kc-libXi-1.8-dev/lib'),
          PosixPath('/nix/store/y2hn0i1yj5haw00k94gg94x2b95f7ip3-libXi-1.8/lib'),
          PosixPath('/nix/store/qbg262axn886y9wkpig25jkpir04zx34-libXrandr-1.5.2-dev/lib'),
          PosixPath('/nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2/lib'),
          PosixPath('/nix/store/7axyaz2kf7g14h8mynzhjdki9jb7v50p-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/1y5y02i5w5mv697vq147y18kzhrqdgmz-harfbuzz-7.2.0-dev/lib'),
          PosixPath('/nix/store/1ysv5sqfqc6ilp8zijq47ar7v4jis5pc-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/z07jc8r9x446ihpny3mxby3bvv9h034c-harfbuzz-7.2.0/lib'),
          PosixPath('/nix/store/nhd9pl3fjkjbdq8hkhy1d8fngds91ffa-libXft-2.3.6-dev/lib'),
          PosixPath('/nix/store/diisnf60j23g9xbj4iqymnyn79hwxi5m-libXft-2.3.6/lib'),
          PosixPath('/nix/store/g5dcv0gd6vmmma0c82dkwkqnnw29d4zk-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/32cl5fvyg4gl43y9wyvvj6a8pg89d6sz-pango-1.50.14/lib'),
          PosixPath('/nix/store/7vgki8vzrlmp7ac4jwr2wf3pwzz8vvr0-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/607zvqgzbi8d5jqhhjypx4d7gbdvjgyf-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib'),
          PosixPath('/nix/store/50wm6rhy9f2qh05hhmf1b8jc4yba0vgx-wayland-protocols-1.31/lib'),
          PosixPath('/nix/store/97m9visxdpfxyb1ppx3k4qgjhygdsa1q-libXinerama-1.1.4-dev/lib'),
          PosixPath('/nix/store/b3p2jigpdj1r6l6znl031wrxgmsbz5pd-libXinerama-1.1.4/lib'),
          PosixPath('/nix/store/fkpn9k24knwgpy3z6h88p9cljzsw284f-cups-2.4.2-dev/lib'),
          PosixPath('/nix/store/x659jhd70y08f46bgz0cclkjl78652gw-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/0ssnwyy41aynhav7jr4dz1y01lfzi86f-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/8j9bjm8sdp006hsgxvm0w2sxpw7sbn9b-cups-2.4.2-lib/lib'),
          PosixPath('/nix/store/i6ka87w3mxgf5qpk8adkhy5jf4irc0hk-cups-2.4.2/lib'),
          PosixPath('/nix/store/yr889rf8a6sbkfifcg8a7qrrgk5d9hx6-gtk+3-3.24.37/lib'),
          PosixPath('/nix/store/npganxfm3ajx3bmm74sk4way4cfwhdj5-librsvg-2.55.1-dev/lib'),
          PosixPath('/nix/store/5pszvfqwnhnxn3hvk2rsvvdb7k9czys6-librsvg-2.55.1/lib'),
          PosixPath('/nix/store/ywwjpdyhar4f3vcqf4qk77vrbr3vj5wl-patchelf-0.15.0/lib'),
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
          PosixPath('/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0/lib'),
          PosixPath('/nix/store/rbwalnmk5a6nj9mbldxzmj11gvacbrsi-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/9rrq7pyapqcs40y11m1yakhsxdpdfkva-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/6dlgwmy1bski6b35x4zqzchwq66b64vj-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/37y0nbz5xhd52hq00xcqf28l98z34z25-libXScrnSaver-1.2.3/lib'),
          PosixPath('/nix/store/xg4dnkk926q6gm8l1vvk3r8zrwc23pgy-libxshmfence-1.3-dev/lib'),
          PosixPath('/nix/store/1sbyv1g55920190897a5c7ns326dr6jl-libxshmfence-1.3/lib'),
          PosixPath('/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib'),
          PosixPath('/nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib'),
          PosixPath('/nix/store/x84lpk5dfbq8nmj3k4p6259qm68g54pk-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/mgqqvnpvh8b9zm7ccilxwharnbmbc1xa-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/fawmbs56hlln3kq5x8g19grmdniqd44r-alsa-lib-1.2.8-dev/lib'),
          PosixPath('/nix/store/821vag0ql6gbzr722lgr7hwrghljvflb-alsa-lib-1.2.8/lib'),
          PosixPath('/nix/store/as7bkjz2fjl7869p2zc4496na7isycbf-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/b1m8z2ycsw3nvq7v918i8pcv4vmazkxd-nspr-4.35/lib'),
          PosixPath('/nix/store/0gy2iw3r6w44m6ywh3z27hdnp80jbzv1-nss-3.79.4-dev/lib'),
          PosixPath('/nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4/lib'),
          PosixPath('/nix/store/nkzqa71nbzrg2mksc598hnikbldwi6a4-libXtst-1.2.3/lib'),
          PosixPath('/nix/store/x5rdw51ynsy5id6n9qkjdidlcrmy942g-libxkbfile-1.1.0-dev/lib'),
          PosixPath('/nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0/lib'),
          PosixPath('/nix/store/2z7k61vxy9ymbacn3zx2j3kn2p1mgii6-libcap-2.68-dev/lib'),
          PosixPath('/nix/store/74yq0jvp356x1yazsk5cx7rpjy1jac0p-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/6j1hbhm2jdp7lkqdf35312ls7kf1sz76-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/w237hnxridnmjjwxfz1s1lfyppdzrrrb-attr-2.5.1/lib'),
          PosixPath('/nix/store/3k3yq754q7lhm07msk0775fq7aqmmp06-libcap-2.68-lib/lib'),
          PosixPath('/nix/store/f2491jgx58hw39w7nsygcl1v3fqdjv0m-libcap-2.68/lib'),
          PosixPath('/nix/store/82nk1z26fizmkid72xzdd5mshmsmlv12-systemd-253.3-dev/lib'),
          PosixPath('/nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib'),
          PosixPath('/nix/store/mpwl0qq9bdj9bahykj19qhyyacbwd3m6-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/ixkv8gr2rzndzh7hrvgny27di9drnm54-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/szg6bamd6lchcdkvlrl8mzzyf4xdgvh6-util-linux-minimal-2.38.1-dev/lib'),
          PosixPath('/nix/store/8jp8h71jhd89dj0hgx3rw7x2yqaz87cx-util-linux-minimal-2.38.1-bin/lib'),
          PosixPath('/nix/store/k3xmcmsbg7mhcn079sl8h1yazvl8zk2d-util-linux-minimal-2.38.1-lib/lib'),
          PosixPath('/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/qi7q5hkzj7rdiwyzyrkzkrnrs8jml30k-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/1j2y381sy5rjnkq38gab6dwisjh451x8-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/lf4r7dvp8zddf36q5sw9bv5p9696pwvr-mesa-23.0.3-dev/lib'),
          PosixPath('/nix/store/b5vb2l3g5k8710i7ismjn7l44ylyhgl8-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/584x45rkkin2i2bazwxba5bk6cahcknm-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/15qxwk046yvyb8gblgl3nir9bhkckmgs-mesa-23.0.3/lib'),
          PosixPath('/nix/store/7sxa7xkfysx814w7nzdqid3n14rrl404-unzip-6.0/lib'),
          PosixPath('/nix/store/7hvrbijmx8sqmf1mw3nvrw9rdnw0lgya-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/yhw6xjfl2x44nkhn1628nk2q2bgzhb8x-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/895w1nfn2119rwmx2815iv2s1p2zhbw2-asar-3.2.0/lib'),
          PosixPath('/nix/store/1z03sav1vdb398qhdxl10glzjfvamaza-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/j7ch0sr0mvf94qyrb2r94q4hmbbrzvlj-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/wj5zmkpghcbfqs6rqnr17vm92bx6fzpi-die-hook/lib'),
          PosixPath('/nix/store/aw4z09cvlpzz24znic2nq1lmfi467l3z-gtk+3-3.24.37-dev/lib'),
          PosixPath('/nix/store/v2absyp4xx76m6kvx17zn5jdbxlj2a97-at-spi2-core-2.48.0-dev/lib'),
          PosixPath('/nix/store/2h8xjfm2c1wg0v6rmnw07cm5z285sapn-dbus-1.14.6-dev/lib'),
          PosixPath('/nix/store/sgd6wl38p3x76aspv91imb88jq04j9i5-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/r8dlmcy5a93qxdgsvsywbg3s51fwyvwi-expat-2.5.0/lib'),
          PosixPath('/nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib/lib'),
          PosixPath('/nix/store/w2rxmc5wqlw28r23rrsvl1qwxq3qlhra-dbus-1.14.6/lib'),
          PosixPath('/nix/store/zhl6wmjjsiclfyy69k37xpc1prswhjmw-glib-2.76.2-dev/lib'),
          PosixPath('/nix/store/qwmhvny4in8134s96ssfy92w5acbwc4c-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib'),
          PosixPath('/nix/store/ddars6g8a8v8nnwf4y2nf9vjb290wqdg-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/mnq0hqsqivdbaqzmzc287l0z9zw8dp15-libffi-3.4.4/lib'),
          PosixPath('/nix/store/pm2xahw7akyr54z9n9pp5w4fkpf56466-gettext-0.21/lib'),
          PosixPath('/nix/store/bmwg0rwxzym74sc1rkdqapc5bmhrys9q-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/bsiz5yk7ixfky0hz43pwx858zr1bglvv-glib-2.76.2-bin/lib'),
          PosixPath('/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib'),
          PosixPath('/nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0/lib'),
          PosixPath('/nix/store/48lsy5szyc0mq39sk7qlk7bapknghqwg-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/v0g6gyw2bzrxdp69raw4fhjhy2mwg3zi-fontconfig-2.14.0-dev/lib'),
          PosixPath('/nix/store/dzc1g33bjz113n6yvx1rbj234dc70nah-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/791i2gs4y19xvqi4il7gqyn26az0sldm-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/hd573q7097cxj5q29pnc3z0rvakz7ga3-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/wqpb61g795dxhbiqkrni5lnpwpdglq2j-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/cvmxdaa0kx3w6gg819kqiqm3hcslak3j-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/81mmv1ap9pf655c8zxi4dxl0xv3jv5rj-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/f15rvn9j4g93b2gd5jvhrszargl0j007-brotli-1.0.9/lib'),
          PosixPath('/nix/store/bw6xcpqzfw3n7zfz7g0cpqgx2y2lac9j-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/yszpxj5q3j8lfxw3df0q0k2c4zmfgyg1-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/4zp9k9pcysbs2hkp5hgzmxdrp0wi95sv-freetype-2.13.0/lib'),
          PosixPath('/nix/store/xccjsf5xxhsm0hna1wm7qlnhykx9n5rz-fontconfig-2.14.0-bin/lib'),
          PosixPath('/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib'),
          PosixPath('/nix/store/fiy6bw01a3wcapbrhadn4zmlf4hqnkc7-pixman-0.42.2/lib'),
          PosixPath('/nix/store/b166iqd0yp2hakz4ablckf6izg7sdisc-libXext-1.3.4-dev/lib'),
          PosixPath('/nix/store/x5bim40wygc2847f3fz2c7g93p9c9fc2-xorgproto-2021.5/lib'),
          PosixPath('/nix/store/8hscqbximgna60z9zlwp1991xz5740xp-libXau-1.0.9-dev/lib'),
          PosixPath('/nix/store/gdrgb1zd8y46a95ly31brsg0xk6yx5b5-libXau-1.0.9/lib'),
          PosixPath('/nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib'),
          PosixPath('/nix/store/h578wcyrdvwpl2mjcgjhq0mzr9x82n1h-libXrender-0.9.10-dev/lib'),
          PosixPath('/nix/store/1xsnjfdqb7ha3jmy05nd437v3wmj887s-libX11-1.8.4-dev/lib'),
          PosixPath('/nix/store/ghcdp347rd8c9gv55z71ghhihdcmzgbk-libxcb-1.14-dev/lib'),
          PosixPath('/nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib'),
          PosixPath('/nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib'),
          PosixPath('/nix/store/n4f65a9nc753mysa4jqszbdqwf83xggz-libXrender-0.9.10/lib'),
          PosixPath('/nix/store/ykbzmsbj9pqd5p627kknkqa2wjcl77d0-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/f7h0vj9wxhfw95vdi7r4lgbg8wz4ir73-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/bk5lpxbpw3545dcdcbv1n5nf33i84k6s-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/6bwwzhz37p4kqzm1dzg2lb96i2iha2sn-libGL-1.6.0/lib'),
          PosixPath('/nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/syfid5mrc3w354m9dpsknhkz80c7a7pm-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/7izvmjgcd7g6gh9wv3flsv3q6yvchvig-cairo-1.16.0/lib'),
          PosixPath('/nix/store/al2s9vpmkb101b82x9ppc0730yv5irqf-fribidi-1.0.12-dev/lib'),
          PosixPath('/nix/store/y71fk27w95cczhlvs93a3bapf9fdh7gs-fribidi-1.0.12/lib'),
          PosixPath('/nix/store/w9cwjmrnqjfh809n7bj0w2pc3xhkxbfi-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/gy1z8sxb7n40cqb7l55knr2f54asyhk4-libtiff-4.5.0-dev/lib'),
          PosixPath('/nix/store/x1w03r5qj2rjlpn0cpl1ps9pg7cjb9vn-libdeflate-1.18/lib'),
          PosixPath('/nix/store/vrrdf78lx9ak6xyqnphlc9mv5723qj0c-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/8jqv1js4xfwrsgcyc3dylarkx321yfkz-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/756zjmk5r6qpfsxd739x20k8xfyzxcwd-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/4mi9v4aqa732fbh3f2gy254r8zw9d8d2-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/8xjzmhw6hgqmynb5f1v7aw2lvafij405-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/1cyi24kkmqr18h3k5s709mwsxcr5ipnp-xz-5.4.3/lib'),
          PosixPath('/nix/store/mjp2kyzs4bhwgldm1y3fw8c1lriwk2jh-libtiff-4.5.0-bin/lib'),
          PosixPath('/nix/store/0kzn589a8p6mkdziasxnd9089wpyyf7i-libtiff-4.5.0/lib'),
          PosixPath('/nix/store/qv30brqnidal8cnki4hl8bi8cjl26al8-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/i22zrk6yjrs404vn5f2vmw15l5m6s633-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/69i3cd922yd336m7rqff0k8854vcg2gl-libICE-1.0.10-dev/lib'),
          PosixPath('/nix/store/v82jw4zj05gxycpq7br3pw0nkmpnx08g-libICE-1.0.10/lib'),
          PosixPath('/nix/store/3mricza7d14ay9s1lflfgscafswjz45r-libSM-1.2.3-dev/lib'),
          PosixPath('/nix/store/3v1j73bdb46jjal42llkgxdabnnadz18-libSM-1.2.3/lib'),
          PosixPath('/nix/store/clhafyjmvyajbmx7kf661gh2fd7mxip6-libXcomposite-0.4.5-dev/lib'),
          PosixPath('/nix/store/5zm9x427zvczis1bc67slvvxbg6zcg0z-libXfixes-6.0.0-dev/lib'),
          PosixPath('/nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0/lib'),
          PosixPath('/nix/store/f8rpx1figm29pfzrzvjhbznk6am56cdz-libXcomposite-0.4.5/lib'),
          PosixPath('/nix/store/qlnd97845qqzz9lmb3xi6ii4b7cf5xvs-libXcursor-1.2.0-dev/lib'),
          PosixPath('/nix/store/h13db26bchiqcf1z99g6s0lja1cb0l9y-libXcursor-1.2.0/lib'),
          PosixPath('/nix/store/53r7ns52gv69i5fjymk5ghcxfj2w0c07-libXdamage-1.1.5-dev/lib'),
          PosixPath('/nix/store/1avxlglsga1764pnskrgdi23s4archf5-libXdamage-1.1.5/lib'),
          PosixPath('/nix/store/gwk3dj6vjas00731svpj3pnr7p6z26kc-libXi-1.8-dev/lib'),
          PosixPath('/nix/store/y2hn0i1yj5haw00k94gg94x2b95f7ip3-libXi-1.8/lib'),
          PosixPath('/nix/store/qbg262axn886y9wkpig25jkpir04zx34-libXrandr-1.5.2-dev/lib'),
          PosixPath('/nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2/lib'),
          PosixPath('/nix/store/7axyaz2kf7g14h8mynzhjdki9jb7v50p-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/1y5y02i5w5mv697vq147y18kzhrqdgmz-harfbuzz-7.2.0-dev/lib'),
          PosixPath('/nix/store/1ysv5sqfqc6ilp8zijq47ar7v4jis5pc-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/z07jc8r9x446ihpny3mxby3bvv9h034c-harfbuzz-7.2.0/lib'),
          PosixPath('/nix/store/nhd9pl3fjkjbdq8hkhy1d8fngds91ffa-libXft-2.3.6-dev/lib'),
          PosixPath('/nix/store/diisnf60j23g9xbj4iqymnyn79hwxi5m-libXft-2.3.6/lib'),
          PosixPath('/nix/store/g5dcv0gd6vmmma0c82dkwkqnnw29d4zk-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/32cl5fvyg4gl43y9wyvvj6a8pg89d6sz-pango-1.50.14/lib'),
          PosixPath('/nix/store/7vgki8vzrlmp7ac4jwr2wf3pwzz8vvr0-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/607zvqgzbi8d5jqhhjypx4d7gbdvjgyf-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib'),
          PosixPath('/nix/store/50wm6rhy9f2qh05hhmf1b8jc4yba0vgx-wayland-protocols-1.31/lib'),
          PosixPath('/nix/store/97m9visxdpfxyb1ppx3k4qgjhygdsa1q-libXinerama-1.1.4-dev/lib'),
          PosixPath('/nix/store/b3p2jigpdj1r6l6znl031wrxgmsbz5pd-libXinerama-1.1.4/lib'),
          PosixPath('/nix/store/fkpn9k24knwgpy3z6h88p9cljzsw284f-cups-2.4.2-dev/lib'),
          PosixPath('/nix/store/x659jhd70y08f46bgz0cclkjl78652gw-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/0ssnwyy41aynhav7jr4dz1y01lfzi86f-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/8j9bjm8sdp006hsgxvm0w2sxpw7sbn9b-cups-2.4.2-lib/lib'),
          PosixPath('/nix/store/i6ka87w3mxgf5qpk8adkhy5jf4irc0hk-cups-2.4.2/lib'),
          PosixPath('/nix/store/yr889rf8a6sbkfifcg8a7qrrgk5d9hx6-gtk+3-3.24.37/lib'),
          PosixPath('/nix/store/npganxfm3ajx3bmm74sk4way4cfwhdj5-librsvg-2.55.1-dev/lib'),
          PosixPath('/nix/store/5pszvfqwnhnxn3hvk2rsvvdb7k9czys6-librsvg-2.55.1/lib'),
          PosixPath('/nix/store/ywwjpdyhar4f3vcqf4qk77vrbr3vj5wl-patchelf-0.15.0/lib'),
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
          PosixPath('/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0/lib'),
          PosixPath('/nix/store/rbwalnmk5a6nj9mbldxzmj11gvacbrsi-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/9rrq7pyapqcs40y11m1yakhsxdpdfkva-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/6dlgwmy1bski6b35x4zqzchwq66b64vj-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/37y0nbz5xhd52hq00xcqf28l98z34z25-libXScrnSaver-1.2.3/lib'),
          PosixPath('/nix/store/xg4dnkk926q6gm8l1vvk3r8zrwc23pgy-libxshmfence-1.3-dev/lib'),
          PosixPath('/nix/store/1sbyv1g55920190897a5c7ns326dr6jl-libxshmfence-1.3/lib'),
          PosixPath('/nix/store/dcd1zhv56rk0d2z7akzfjgzr076c4jl9-gcc-12.2.0/lib'),
          PosixPath('/nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib'),
          PosixPath('/nix/store/x84lpk5dfbq8nmj3k4p6259qm68g54pk-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/mgqqvnpvh8b9zm7ccilxwharnbmbc1xa-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/fawmbs56hlln3kq5x8g19grmdniqd44r-alsa-lib-1.2.8-dev/lib'),
          PosixPath('/nix/store/821vag0ql6gbzr722lgr7hwrghljvflb-alsa-lib-1.2.8/lib'),
          PosixPath('/nix/store/as7bkjz2fjl7869p2zc4496na7isycbf-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/b1m8z2ycsw3nvq7v918i8pcv4vmazkxd-nspr-4.35/lib'),
          PosixPath('/nix/store/0gy2iw3r6w44m6ywh3z27hdnp80jbzv1-nss-3.79.4-dev/lib'),
          PosixPath('/nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4/lib'),
          PosixPath('/nix/store/nkzqa71nbzrg2mksc598hnikbldwi6a4-libXtst-1.2.3/lib'),
          PosixPath('/nix/store/x5rdw51ynsy5id6n9qkjdidlcrmy942g-libxkbfile-1.1.0-dev/lib'),
          PosixPath('/nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0/lib'),
          PosixPath('/nix/store/2z7k61vxy9ymbacn3zx2j3kn2p1mgii6-libcap-2.68-dev/lib'),
          PosixPath('/nix/store/74yq0jvp356x1yazsk5cx7rpjy1jac0p-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/6j1hbhm2jdp7lkqdf35312ls7kf1sz76-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/w237hnxridnmjjwxfz1s1lfyppdzrrrb-attr-2.5.1/lib'),
          PosixPath('/nix/store/3k3yq754q7lhm07msk0775fq7aqmmp06-libcap-2.68-lib/lib'),
          PosixPath('/nix/store/f2491jgx58hw39w7nsygcl1v3fqdjv0m-libcap-2.68/lib'),
          PosixPath('/nix/store/82nk1z26fizmkid72xzdd5mshmsmlv12-systemd-253.3-dev/lib'),
          PosixPath('/nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib'),
          PosixPath('/nix/store/mpwl0qq9bdj9bahykj19qhyyacbwd3m6-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/ixkv8gr2rzndzh7hrvgny27di9drnm54-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/szg6bamd6lchcdkvlrl8mzzyf4xdgvh6-util-linux-minimal-2.38.1-dev/lib'),
          PosixPath('/nix/store/8jp8h71jhd89dj0hgx3rw7x2yqaz87cx-util-linux-minimal-2.38.1-bin/lib'),
          PosixPath('/nix/store/k3xmcmsbg7mhcn079sl8h1yazvl8zk2d-util-linux-minimal-2.38.1-lib/lib'),
          PosixPath('/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/qi7q5hkzj7rdiwyzyrkzkrnrs8jml30k-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/1j2y381sy5rjnkq38gab6dwisjh451x8-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/lf4r7dvp8zddf36q5sw9bv5p9696pwvr-mesa-23.0.3-dev/lib'),
          PosixPath('/nix/store/b5vb2l3g5k8710i7ismjn7l44ylyhgl8-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/584x45rkkin2i2bazwxba5bk6cahcknm-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/15qxwk046yvyb8gblgl3nir9bhkckmgs-mesa-23.0.3/lib')],
 'paths': [PosixPath('/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib'),
                          PosixPath('/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib'),
                          PosixPath('/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib')]}
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib
    libXext.so.6 -> found: /nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib
    libxcb.so.1 -> found: /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib:/nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib:/nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting interpreter of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib:/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib:/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib:/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib
setting interpreter of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/code
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgio-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libnss3.so -> found: /nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4/lib
    libnssutil3.so -> found: /nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4/lib
    libsmime3.so -> found: /nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4/lib
    libnspr4.so -> found: /nix/store/b1m8z2ycsw3nvq7v918i8pcv4vmazkxd-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0/lib
    libdbus-1.so.3 -> found: /nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib/lib
    libdrm.so.2 -> found: /nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/yr889rf8a6sbkfifcg8a7qrrgk5d9hx6-gtk+3-3.24.37/lib
    libpango-1.0.so.0 -> found: /nix/store/32cl5fvyg4gl43y9wyvvj6a8pg89d6sz-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/7izvmjgcd7g6gh9wv3flsv3q6yvchvig-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib
    libXcomposite.so.1 -> found: /nix/store/f8rpx1figm29pfzrzvjhbznk6am56cdz-libXcomposite-0.4.5/lib
    libXdamage.so.1 -> found: /nix/store/1avxlglsga1764pnskrgdi23s4archf5-libXdamage-1.1.5/lib
    libXext.so.6 -> found: /nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib
    libXfixes.so.3 -> found: /nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0/lib
    libXrandr.so.2 -> found: /nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2/lib
    libgbm.so.1 -> found: /nix/store/15qxwk046yvyb8gblgl3nir9bhkckmgs-mesa-23.0.3/lib
    libexpat.so.1 -> found: /nix/store/r8dlmcy5a93qxdgsvsywbg3s51fwyvwi-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib
    libxkbcommon.so.0 -> found: /nix/store/p82p6zkizrd4h798hr8k3wlnnnfczfxb-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/821vag0ql6gbzr722lgr7hwrghljvflb-alsa-lib-1.2.8/lib
    libatspi.so.0 -> found: /nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib:/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib:/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib:/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib:/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode:/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib:/nix/store/0rjdmbbz3xs37qi3jgxxwb62h8s0l7y8-nss-3.79.4/lib:/nix/store/b1m8z2ycsw3nvq7v918i8pcv4vmazkxd-nspr-4.35/lib:/nix/store/hsix2zmfbjy7zcap537vymikihsmc53d-at-spi2-core-2.48.0/lib:/nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib/lib:/nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib:/nix/store/yr889rf8a6sbkfifcg8a7qrrgk5d9hx6-gtk+3-3.24.37/lib:/nix/store/32cl5fvyg4gl43y9wyvvj6a8pg89d6sz-pango-1.50.14/lib:/nix/store/7izvmjgcd7g6gh9wv3flsv3q6yvchvig-cairo-1.16.0/lib:/nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib:/nix/store/f8rpx1figm29pfzrzvjhbznk6am56cdz-libXcomposite-0.4.5/lib:/nix/store/1avxlglsga1764pnskrgdi23s4archf5-libXdamage-1.1.5/lib:/nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib:/nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0/lib:/nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2/lib:/nix/store/15qxwk046yvyb8gblgl3nir9bhkckmgs-mesa-23.0.3/lib:/nix/store/r8dlmcy5a93qxdgsvsywbg3s51fwyvwi-expat-2.5.0/lib:/nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib:/nix/store/p82p6zkizrd4h798hr8k3wlnnnfczfxb-libxkbcommon-1.5.0/lib:/nix/store/821vag0ql6gbzr722lgr7hwrghljvflb-alsa-lib-1.2.8/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting interpreter of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib:/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib:/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib:/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting interpreter of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib:/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib:/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib:/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting interpreter of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib
setting RPATH to: /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib:/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib:/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib:/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib:/nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib:/nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib:/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib:/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib
    libxkbfile.so.1 -> found: /nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib:/nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting interpreter of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib
setting RPATH to: /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib:/nix/store/2agnf83j2xp1sljysvdkz3qqyrffhwqw-fontconfig-2.14.0-lib/lib:/nix/store/3y9dy6scnzqw0mqkbwrsgimpn9zh4rcp-libdbusmenu-glib-16.04.0/lib:/nix/store/x32mzk3bcv6l745sspsa9l9z46s7q1wv-wayland-1.22.0/lib:/nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib:/nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib:/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/kd4y6bdbfmbkh05vib2n8igim6g31mdl-libsecret-0.20.5/lib:/nix/store/n0bf4ddl69nk0lm6awh834syxqh0d3ss-glib-2.76.2/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/vscode-encrypt/build/Release/vscode-encrypt-native.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
searching for dependencies of /nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib
    libxkbfile.so.1 -> found: /nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0/lib
    libgcc_s.so.1 -> found: /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
setting RPATH to: /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib:/nix/store/zh0yri09mphck7zsinrscxfng2kyi87v-libxkbfile-1.1.0/lib:/nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/z34r5fkvlg07livigh9l442718vswbxq-vscode-1.78.2
```
