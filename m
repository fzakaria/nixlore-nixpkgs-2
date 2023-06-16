From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.79.1 -> 1.79.2
Date: Fri, 16 Jun 2023 00:28:13 +0000
Message-ID: <238020.c1593881813@nixpkgs.nixlore.dev>
In-Reply-To: <238020@nixpkgs.nixlore.dev>
References: <238020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238020#issuecomment-1593881813
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/dv9b0lfkk35y3d41mq54fm11a3xnn97c-code.desktop.drv
  /nix/store/ls8rwajfgx80f5m7may2kz3sf6vx7229-code-url-handler.desktop.drv
  /nix/store/znwymja4qhc0w5adrrpvkxm4cr2kqiaq-VSCode_1.79.2_linux-x64.tar.gz.drv
  /nix/store/33ngfcawsmawbgw2xq3ibdmxvnb6ah2c-vscode-1.79.2.drv
these 217 paths will be fetched (83.09 MiB download, 420.86 MiB unpacked):
  /nix/store/p9k0nnihp7xwwiiy4kj2h32rlvmd5pam-alsa-lib-1.2.9
  /nix/store/jxg9c8z9sg48pdljpzhh0l9xi6gil6fv-alsa-lib-1.2.9-dev
  /nix/store/r4waxmm8mnbyjdclb7qb7f44lr06q42a-alsa-topology-conf-1.2.5.1
  /nix/store/y6j4rgq2kcqzkcsi1r25vryjz57p26vn-alsa-ucm-conf-1.2.9
  /nix/store/s01r7szpfprbgs98zan696f34zy8a73y-asar-3.2.0
  /nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0
  /nix/store/2kmq844giaxm08jq08nlh5p9fr1d6l18-at-spi2-core-2.48.0-dev
  /nix/store/gd99cp5iaz6ww5g31rklr4c5hf96a89x-attr-2.5.1-bin
  /nix/store/s1z4z9kk3lri6qngvb5ndf61kzj0gaaw-attr-2.5.1-dev
  /nix/store/h3fl58hdgpgpripia88rkg5pp8w99hb7-auto-patchelf-hook
  /nix/store/5yn341hq65053jfkj5cw4d3xmg8z90yw-avahi-0.8
  /nix/store/p3jcivn7gg00ng8bgygpcygppkfzzcan-binutils-wrapper-2.40
  /nix/store/nlnm1gclhsidc663kj19h2skz5dbrb51-bzip2-1.0.8-dev
  /nix/store/67lcda9pla0kmqzabpl3nxxq7z6v4rr6-cairo-1.16.0
  /nix/store/zx2061slzpa57qbpy499h2wj7bh063qj-cairo-1.16.0-dev
  /nix/store/n90mag2496mma9bcnb8861liby6bjrk0-cryptsetup-2.6.1
  /nix/store/xr6jp8fvs42dhprkqfrb5gwp41gs6747-cups-2.4.3
  /nix/store/bd6mf6da2dni9b3iaa9qckgmvgzdn9cb-cups-2.4.3-dev
  /nix/store/2dg216cdxa7kpv2s207m7qn8a5rhkaxw-cups-2.4.3-lib
  /nix/store/58wgdhpjjcg8r6inbgv6dbsk9kzcjb9a-curl-8.1.1
  /nix/store/6c7gldf3gajxgwafdma342yly9ryw1lw-curl-8.1.1-bin
  /nix/store/jx6q4hbr293phigs8d9hzs9prsyff9zz-curl-8.1.1-dev
  /nix/store/65apc9s7qhgbbn4yzbw0ndd94acjdbj1-curl-8.1.1-man
  /nix/store/jvadwgpvasy07pid8kg9ksszyrjdk03p-dbus-1.14.6
  /nix/store/7vqy5m58iz9kpds2xswjx2gknbq3bvps-dbus-1.14.6-dev
  /nix/store/zfq6zbas8iwmhrvhnm58nj8z3n574ddh-dbus-1.14.6-lib
  /nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib
  /nix/store/bls9b68bf5lzlkhqnmy4qs2q5na6fz02-dejavu-fonts-minimal-2.37
  /nix/store/7sn7lqzj38xhblxbwikmm3pnxy41i6zp-desktop-file-utils-0.26
  /nix/store/rxiqzbv027a3nfcczfls040xj77rgczc-die-hook
  /nix/store/cmrna7408s2ynfi0h365g19inqqrk62n-dns-root-data-2019-01-11
  /nix/store/bx6bs3j995hzdbz7almh4lylv9aabk29-elfutils-0.189
  /nix/store/4h6q2qbrxjf6aq4x903ay7cp42m3s25p-expand-response-params
  /nix/store/2gk7dlw82lhwkmw9n6py6fpr7qamfyxh-expat-2.5.0-dev
  /nix/store/g73qfqjgq66lhzpi5qs6d82mah84vzj3-fontconfig-2.14.0
  /nix/store/mab120ipchq3kg8sb8nn9pwjcz9g0dv8-fontconfig-2.14.0-bin
  /nix/store/c2nk2wjgmqj5dilf46fxsrx6kabb33p1-fontconfig-2.14.0-dev
  /nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib
  /nix/store/rnrl4zcjcfxqmm982364hlpf3m83nx2m-freetype-2.13.0
  /nix/store/zyspah33ds936rrnbyd6xjibrmihbr7l-freetype-2.13.0-dev
  /nix/store/yk0xw06gq7hs291l5g9r4a7l00d5f8lp-fribidi-1.0.13
  /nix/store/rl9g246h5xjifghvl11gql3l1g315lb2-fribidi-1.0.13-dev
  /nix/store/0dlkl57qg0l063d4zdcrnw4pyrnzgf60-gdk-pixbuf-2.42.10
  /nix/store/v8g3ap7h4pgvbf1m0735asgzazqkaj4m-gdk-pixbuf-2.42.10-dev
  /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2
  /nix/store/kxm6ikh9p3931w8409nc1iis9wkhmqaf-glib-2.76.2-bin
  /nix/store/wr7fslsrvl1ihnhdagp7hsb5sii3iwha-glib-2.76.2-dev
  /nix/store/y5qbvcd02l03dzbq524vlkjw0b1ak7is-glibc-iconv-2.37
  /nix/store/c49rcc2gmgp7xfbirmfvnjfrkismhcri-gmp-with-cxx-6.2.1
  /nix/store/83j8d6q0vb0ffflnfxcwc0876vaqsbdy-gmp-with-cxx-6.2.1-dev
  /nix/store/wvdaky3kx24blxdh1my6hysyp7lr55c6-gnupg-2.4.0
  /nix/store/lcg2l4azvr47s4zpbxcpsbklz4dksdbd-gnutls-3.8.0
  /nix/store/acz51h2gp3sjn4gfray8llixs3xamhvn-gobject-introspection-1.76.1
  /nix/store/mcbfr7f8yf1d1yazbgllxss94gq07xzk-graphite2-1.3.14
  /nix/store/32bjn123jlg291nwcrdirxpg6y666xhh-graphite2-1.3.14-dev
  /nix/store/pcwzznjdqchas11bwspp1zj1akhibdk0-gsettings-desktop-schemas-44.0
  /nix/store/kx164f6plmdd1d1nl6k3nkid6jh9bsm8-gtk+3-3.24.37
  /nix/store/ik9495ryamq8kiq8lx1z81b46plw5rpz-gtk+3-3.24.37-dev
  /nix/store/spl44ld2dp295p5y2s5c63lmaciz3x5l-harfbuzz-7.3.0
  /nix/store/sw5iz13q07rpjk4daf2c6fz6kvhc0w4p-harfbuzz-7.3.0-dev
  /nix/store/p9dgr86q5152cghhgv68xnvh80hvrvsx-hwdata-0.370
  /nix/store/sbmlx3lfc9m12qka9hl1069hpwhfc9na-icu4c-73.1
  /nix/store/kdah7i2ba8dd5z4hvijvg2l08kzgqimw-icu4c-73.1-dev
  /nix/store/307kn3q97lj36gnmvdmk2wrnmk8adwgz-iptables-1.8.9
  /nix/store/12k85lvdrmjxzd8f5z561m3d23l3p55m-iso-codes-4.11.0
  /nix/store/r4v8rwkyc6j677ybrp4phqrxinn2pmpj-json-c-0.16
  /nix/store/f03qgrz9l8ab3kksg2w7gc8ql7q03nf0-json-glib-1.6.6
  /nix/store/cw3vvzl0ql7s4hb7cw0fw1y60pz7wmlp-libGL-1.6.0
  /nix/store/234pnqsg835bnpwpvvcc6sra2ln5db2i-libGL-1.6.0-dev
  /nix/store/23zdx5zdr9samzg6j33z00mkh8bks2yc-libICE-1.0.10
  /nix/store/ih9zabgfmrgwilwnccbqxijgsd0k8zmp-libICE-1.0.10-dev
  /nix/store/hn7z3hrzmskj35qcziisxj5nkvhz3qsq-libSM-1.2.3
  /nix/store/vm2x9ah2gqzkvnzskwv2a50kp7xfwjjj-libSM-1.2.3-dev
  /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4
  /nix/store/r7zf54pwakyvirwl3z868mqbniggfwgw-libX11-1.8.4-dev
  /nix/store/wm6pmj1ycwk9hfbw93vrrc9pxshzikyj-libXScrnSaver-1.2.3
  /nix/store/5k557nwng8ml8g2jdnp2pr5ris9ca8n0-libXau-1.0.9
  /nix/store/raffinidbldy0d0sy72wh202x24qhikm-libXau-1.0.9-dev
  /nix/store/9c2c736yc33z0n206dvr9zrgk4cly1cz-libXcomposite-0.4.5
  /nix/store/6h8l57gdylr0yb8lijn0d3j8s30i7hhb-libXcomposite-0.4.5-dev
  /nix/store/vk8wm4b9j3njdrgyav3bsf2mffnginl3-libXcursor-1.2.0
  /nix/store/23fj8lbjdmfnhqw9v2pg72ib55y1w6jw-libXcursor-1.2.0-dev
  /nix/store/npj9qclcn8slz3vklizn7gdlaycxah7x-libXdamage-1.1.5
  /nix/store/f9ii2qz6pqc54n9387fa6arklmj8q951-libXdamage-1.1.5-dev
  /nix/store/fggvs3djzgwzj1ihdxdji8r1ac4567q8-libXdmcp-1.1.3
  /nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4
  /nix/store/2igfz5860v3fvrxlpdk5apzpbkhc7x2p-libXext-1.3.4-dev
  /nix/store/fj33xyjc6ik97r1cb3qawyf1p9pqmg9j-libXfixes-6.0.0
  /nix/store/4vdzi3z0nz3rg91zgxh08zj71rx7h77r-libXfixes-6.0.0-dev
  /nix/store/lqh03z66sp9mka0flja4z8f7kihw8ihj-libXft-2.3.6
  /nix/store/zy5ldkfhh7kvd18b4dpagm3awzknz1ag-libXft-2.3.6-dev
  /nix/store/bb8jqjvjpi3dalyk9mf5kqrq2cdv80x5-libXi-1.8
  /nix/store/8y9xb6j8z4bk4q15wiq0giyvkxa8sr61-libXi-1.8-dev
  /nix/store/31yyy956djvafx92v9m6hfwn76cghzzx-libXinerama-1.1.4
  /nix/store/cmsjp5cpcpgbp2m4ygz1br4zy1qwda6n-libXinerama-1.1.4-dev
  /nix/store/qp72lhfhnh5q3smb2p87z7zqsd1yg9jq-libXrandr-1.5.2
  /nix/store/lxalhqvj310z8srm2jlg6gdhc2099q0g-libXrandr-1.5.2-dev
  /nix/store/40ga418idbllr0py41wkm725ancryrxw-libXrender-0.9.10
  /nix/store/4cq1iiv8fzyjzhcxg258525fwardm8mv-libXrender-0.9.10-dev
  /nix/store/lx995rkyqjlg1p2ywplrmg3nhyij5j57-libXtst-1.2.3
  /nix/store/zx5zc6l2fajrn1kb0qw45yyvacv4fn3l-libXxf86vm-1.1.5
  /nix/store/zspvjmlv43my4sqxw557w10g01bb8mjg-libXxf86vm-1.1.5-dev
  /nix/store/l542pz0ydhr95vi2mj70a2rpkj0040db-libapparmor-3.1.4
  /nix/store/p5k24b34453dxjmr6c89ix44v9kb6d5x-libassuan-2.5.5
  /nix/store/pgk90ca341yz8x9y2lcvxsb1rdwv2szh-libbpf-1.2.0
  /nix/store/fj8sfd8c5gw09k9w6ziysnkskpr192yx-libcap-2.69
  /nix/store/r2l0lpqhs0gqmg1i9cmf6mqzwmkjfjk7-libcap-2.69-dev
  /nix/store/rkgz0sc0zs3xvl2pk90z8id93qxw0wls-libcbor-unstable-2023-01-29
  /nix/store/dyns7mkxnkfx45qkmrmi4sphwvy0ml09-libdaemon-0.14
  /nix/store/q1ngh34q9zsw514qfm398m8kyrqz39bh-libdatrie-2019-12-20-lib
  /nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0
  /nix/store/jr3mh3kifbi9ajsk6v0bb2br7r7b39y5-libdeflate-1.18
  /nix/store/8mnhabg3pn8wdav75k0dfq1c79qr3asp-libdrm-2.4.115
  /nix/store/cprbdvxmsv1zwsrn58d13fgcwja93kn8-libdrm-2.4.115-bin
  /nix/store/ss7jjw2kl3w1k803hcjg98vkzysrq0zs-libdrm-2.4.115-dev
  /nix/store/c0vfgxfx0l12zsml8i45p5m1p2zfzzbl-libelf-0.8.13
  /nix/store/6mxy42imfq6klir4gs74s7hghap0v788-libepoxy-1.5.10
  /nix/store/yahsdrzpfrfdyw3hxjf3fv17gv2m1xl3-libevent-2.1.12
  /nix/store/npq2ab5xrlfdal3fa6a0v5aalc9jg4b2-libffi-3.4.4-dev
  /nix/store/qddld8nj8x4fx9s1j8jidrfch4a12v0d-libfido2-1.13.0
  /nix/store/72hwj6dppab2gh7kfaas027ljdn9y383-libgcrypt-1.10.2
  /nix/store/g05rad0jjmz4r7n0c2pdz6ckqfajbs7h-libglvnd-1.6.0
  /nix/store/p5mjfg87999bgss9693cjy61c2br4467-libglvnd-1.6.0-dev
  /nix/store/v37i4li10z5z79k9fgkm97i626iyka1s-libgpg-error-1.47
  /nix/store/vaj3vs87fligvv3grnci65hprlbnh87i-libgpg-error-1.47-dev
  /nix/store/5qr2rb1gcbxd1wf87a6677bqc8m8mm35-libjpeg-turbo-2.1.5.1
  /nix/store/63qan6kabcjjjm9a5531mlplhaaximzd-libjpeg-turbo-2.1.5.1-bin
  /nix/store/a0dg8ajzl7x58lci26742xwsnl2497db-libjpeg-turbo-2.1.5.1-dev
  /nix/store/m02yr5s100asd7yw8ifyzv357nc1653m-libkrb5-1.20.1
  /nix/store/7d5wd5098zppm51l87h46v1ncln0spgr-libkrb5-1.20.1-dev
  /nix/store/vdvn2s1iq7a0r8ykrfkb6qixdj4ndzkq-libmicrohttpd-0.9.71
  /nix/store/i0qyp9rnsbgk9zvbz8ir9053xcs763rk-libmnl-1.0.5
  /nix/store/gjfckjq1hn7r89lnv253k5hb55ndr3jr-libnetfilter_conntrack-1.0.9
  /nix/store/zap529vl60z5mw8lbcx2zwdbvc6c89w0-libnfnetlink-1.0.2
  /nix/store/y9hrn0mvsnrgfgdx1s1s428qp148d43k-libnftnl-1.2.5
  /nix/store/0i0l5ya3jvcccfyc124hd5lh3sz7za74-libnl-3.7.0
  /nix/store/bzh50x048h0kkkpz2ygvabgmccg60p3n-libnotify-0.8.2
  /nix/store/zw05pdzn2hkpr1ddi3aidjb6lhymggjl-libnotify-0.8.2-dev
  /nix/store/mwr4r6qsm6nrj2kdn7biaiv7wi8izp6l-libpaper-1.1.28
  /nix/store/mwrzj6g25a7wwbwwqc6mw9dnl71g7xk0-libpcap-1.10.4
  /nix/store/z0f7vmyzh5c55zklhq07ygwaq4qlffrp-libpciaccess-0.16
  /nix/store/ycmidfcy668xcg1z3s4y1bf91yhww0dp-libpng-apng-1.6.39
  /nix/store/fnj41s59bfjqlxpnmj7xw636hhr4vr6m-libpng-apng-1.6.39-dev
  /nix/store/jnc232bajx1cv7043l8rff4ga5ci0rx3-libpsl-0.21.2
  /nix/store/7rilriaq340i59b10rxndhvj1vcphllv-librsvg-2.55.1
  /nix/store/y42jj37x5zwfmxyrpqzazwkmhvj5mnp1-librsvg-2.55.1-dev
  /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5
  /nix/store/59y9qsg958knc0706rxamv2pbxp5rq2z-libsecret-0.20.5-dev
  /nix/store/s6vvaq8rvg660mf24qhdd6am9zx3qwgb-libselinux-3.3
  /nix/store/gibp8yli4p6ylqyvqpf7k2vd803iwckp-libsoup-2.74.3
  /nix/store/llhi1lvny831p7wvzqgk254jvl64g355-libsoup-3.4.2
  /nix/store/q2n0pi3s7ib1vs3hr1g9amr6z58dqw6i-libssh2-1.11.0
  /nix/store/wfvzazy04m5vz54xw6sbqvpx97d549f1-libssh2-1.11.0-dev
  /nix/store/shj33laf99qsnwjkb247ys0s5ki5cgjq-libtasn1-4.19.0
  /nix/store/1d8mi9v2j7gv8g43fmsjjwqf9d9cbax6-libthai-0.1.29
  /nix/store/kap249b8lr0si1xhj8yf4hpc4qsqc2fd-libtiff-4.5.0
  /nix/store/icnxv92nczd6g3cz8hq1giaigwqsws37-libtiff-4.5.0-bin
  /nix/store/0sl5kcmqnik436s2v2wm5i3m6jm3zzgp-libtiff-4.5.0-dev
  /nix/store/pfy6zd8n21rdhgrra8wm3w2hmhgc18c0-libusb-1.0.26
  /nix/store/5w8m8vqdmfq67hvbhyc0jh1qvqn2ds96-libuv-1.45.0
  /nix/store/lpvam42l2yx5p9wwmmwfcc3xdgspib9w-libuv-1.45.0-dev
  /nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14
  /nix/store/88qn9vl1dpjb3wy34bxjcjmmsscrc4gk-libxcb-1.14-dev
  /nix/store/yfkcwkmxr0xgvqzrd0k507zq7ix3m68d-libxkbcommon-1.5.0
  /nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0
  /nix/store/yhy1wcfw5rl27rqzlbmv8007fl2g5y35-libxkbfile-1.1.0-dev
  /nix/store/dml1bsf721skp07qakv3dxlvhkwknkxl-libxshmfence-1.3
  /nix/store/9g7za7rsf0jw25nirmcqmrq1y2shgxv2-libxshmfence-1.3-dev
  /nix/store/aki702vfh9q5h7m5aqxr9cia1qsvk80d-lvm2-2.03.21-lib
  /nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook
  /nix/store/5i7b8n8a8ivyz5ianxig1m18pq6zmyzl-mesa-23.1.1
  /nix/store/5qp49d88hjfbikmrsbzkipyh69s07c2m-mesa-23.1.1-dev
  /nix/store/i7p0xh2ljwddmrpdw30ff2n4h7wylhn1-mirrors-list
  /nix/store/fxadh2bk1lj4s6s5inwf3asp9isbd23m-nettle-3.9
  /nix/store/q0917lgc0psq9xkicbgd2k5wdakk1v84-nghttp2-1.51.0
  /nix/store/m3yf7yf3sj4xs0kxgw01niz89sk2cg1x-nghttp2-1.51.0-bin
  /nix/store/w9c4lnqynvxwjy1ahz8ibw5bpsp0cv03-nghttp2-1.51.0-dev
  /nix/store/8k6691smjpfxhwzg1gf7dxs84rb4rp6c-nghttp2-1.51.0-lib
  /nix/store/1dyx7vs2isj2yl81ik2f3zxzwp3l233p-nodejs-18.16.0
  /nix/store/ga3qd7nwmcdlya5hqckjfl8fy42mh0nz-npth-1.6
  /nix/store/3mqqrp79hxas6vv14p73wd6nbvwsk90m-nspr-4.35
  /nix/store/nmgxgvgi4wll4c07hl0jafh3mafzvbjx-nspr-4.35-dev
  /nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4
  /nix/store/ycpq6lsdbackh8jzmdhicr15iwxclq9y-nss-3.79.4-dev
  /nix/store/f9kw43anjpb65qjl5wbrx3nmncmng2mj-openssl-3.0.9
  /nix/store/ayzqr9lry5fsmdl0mc6cgnkh85w0wbsy-openssl-3.0.9-bin
  /nix/store/iy6mgp9apfmlghwwblfla88jsg4yn2zf-openssl-3.0.9-dev
  /nix/store/g3gb5jydj9zvak3qpqjh4qnpfpx3vzvz-p11-kit-0.24.1
  /nix/store/yvf9s71nkckxvr5p0szvim0cp43ybi9s-pango-1.50.14
  /nix/store/6php9bki4zwi6v7mmwbiw33xfa6w7s8i-pango-1.50.14-bin
  /nix/store/3xh0pkq5alxfjiplxvvxv8i1zvr1ljnd-pango-1.50.14-dev
  /nix/store/bklx1dn2skrxqzk68ccif0x5wcb8wkpn-pcre-8.45
  /nix/store/k5n5z95wdzzxj0m6q5plh7z8jh26smxk-pcsclite-1.9.5
  /nix/store/nqzp9xjj5rdd615mkjwawp4xhkx1l8rp-pixman-0.42.2
  /nix/store/h841f0bbj0l35ajnpplizzpgi0h2r445-publicsuffix-list-unstable-2023-02-16
  /nix/store/hqcisr551f9fyzphppagpc7sxqrh7vdy-python3-3.10.11-env
  /nix/store/4qd8yrqrwzlckkfmiv75vdfzs2xf7xlr-python3.10-pyelftools-0.29
  /nix/store/h5npwld0crlvbsyp2axpk4xq0537c0id-ripgrep-13.0.0
  /nix/store/5hifxz2slc7pa5p6dr8l6d0b44s8vzrx-shared-mime-info-2.2
  /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3
  /nix/store/3j411mqlnk4a56cgvs706f5jsxayknc1-systemd-253.3-dev
  /nix/store/acil9kgyls9cl1aayb3fgyh6jaydqy8b-tpm2-tss-3.2.0
  /nix/store/2dawm0vpz814c04j0nng66raaczyz567-tracker-3.5.1
  /nix/store/dmcarl47j3qijz07dlwasl7d0jdvsakm-unbound-1.17.1-lib
  /nix/store/f4khhv85sp9qffyicshipv2n20lx8n8p-unzip-6.0
  /nix/store/ddrywij7z3zjjg3h929fnzxzbq4qy12x-util-linux-minimal-2.39
  /nix/store/l2z5945xj6kd6d80x1fnmfz6n3ygs0ia-util-linux-minimal-2.39-dev
  /nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0
  /nix/store/bbfj8l68x266vpa3my7b1jh5fz6rs50q-wayland-1.22.0-bin
  /nix/store/czn8ibb15qy385c5fgq3yprifr4zx8sc-wayland-1.22.0-dev
  /nix/store/v5bbcqa3a92rh8nkm5fc5x91djd6bbk6-wayland-protocols-1.31
  /nix/store/6jc2fswrh1vsxmc3m70jxyhsyn4980y8-wrap-gapps-hook
  /nix/store/vbvlb00dqa8i6zbwc2clqnji39bf1qss-xcb-util-0.4.1
  /nix/store/3msz3d14yvwizkifp3raqlm3hwayrx1j-xcb-util-0.4.1-dev
  /nix/store/0zl3x9ggy4sdik97cgbijkalllmkw70b-xkeyboard-config-2.33
  /nix/store/xrpp2qqfkkzwsc2kwf0lwgsb45qkw8vw-xorgproto-2021.5
  /nix/store/5aa85hq44zhrk880yc78zaj05dbrjknn-xz-5.4.3-dev
copying path '/nix/store/bls9b68bf5lzlkhqnmy4qs2q5na6fz02-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/pcwzznjdqchas11bwspp1zj1akhibdk0-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ddrywij7z3zjjg3h929fnzxzbq4qy12x-util-linux-minimal-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/v5bbcqa3a92rh8nkm5fc5x91djd6bbk6-wayland-protocols-1.31' from 'https://cache.nixos.org'...
copying path '/nix/store/xrpp2qqfkkzwsc2kwf0lwgsb45qkw8vw-xorgproto-2021.5' from 'https://cache.nixos.org'...
copying path '/nix/store/r4waxmm8mnbyjdclb7qb7f44lr06q42a-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rxiqzbv027a3nfcczfls040xj77rgczc-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/cmrna7408s2ynfi0h365g19inqqrk62n-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/y6j4rgq2kcqzkcsi1r25vryjz57p26vn-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/12k85lvdrmjxzd8f5z561m3d23l3p55m-iso-codes-4.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h5npwld0crlvbsyp2axpk4xq0537c0id-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2gk7dlw82lhwkmw9n6py6fpr7qamfyxh-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bx6bs3j995hzdbz7almh4lylv9aabk29-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/nlnm1gclhsidc663kj19h2skz5dbrb51-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/f4khhv85sp9qffyicshipv2n20lx8n8p-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/65apc9s7qhgbbn4yzbw0ndd94acjdbj1-curl-8.1.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/4h6q2qbrxjf6aq4x903ay7cp42m3s25p-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/gd99cp5iaz6ww5g31rklr4c5hf96a89x-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/yk0xw06gq7hs291l5g9r4a7l00d5f8lp-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/c49rcc2gmgp7xfbirmfvnjfrkismhcri-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y5qbvcd02l03dzbq524vlkjw0b1ak7is-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/mcbfr7f8yf1d1yazbgllxss94gq07xzk-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/p9dgr86q5152cghhgv68xnvh80hvrvsx-hwdata-0.370' from 'https://cache.nixos.org'...
copying path '/nix/store/p3jcivn7gg00ng8bgygpcygppkfzzcan-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/s1z4z9kk3lri6qngvb5ndf61kzj0gaaw-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p9k0nnihp7xwwiiy4kj2h32rlvmd5pam-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/sbmlx3lfc9m12qka9hl1069hpwhfc9na-icu4c-73.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rl9g246h5xjifghvl11gql3l1g315lb2-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r4v8rwkyc6j677ybrp4phqrxinn2pmpj-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/5k557nwng8ml8g2jdnp2pr5ris9ca8n0-libXau-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/23zdx5zdr9samzg6j33z00mkh8bks2yc-libICE-1.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/fggvs3djzgwzj1ihdxdji8r1ac4567q8-libXdmcp-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/g73qfqjgq66lhzpi5qs6d82mah84vzj3-fontconfig-2.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rkgz0sc0zs3xvl2pk90z8id93qxw0wls-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/l542pz0ydhr95vi2mj70a2rpkj0040db-libapparmor-3.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fj8sfd8c5gw09k9w6ziysnkskpr192yx-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/32bjn123jlg291nwcrdirxpg6y666xhh-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/raffinidbldy0d0sy72wh202x24qhikm-libXau-1.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dyns7mkxnkfx45qkmrmi4sphwvy0ml09-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hn7z3hrzmskj35qcziisxj5nkvhz3qsq-libSM-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/83j8d6q0vb0ffflnfxcwc0876vaqsbdy-gmp-with-cxx-6.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ih9zabgfmrgwilwnccbqxijgsd0k8zmp-libICE-1.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q1ngh34q9zsw514qfm398m8kyrqz39bh-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/r2l0lpqhs0gqmg1i9cmf6mqzwmkjfjk7-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jr3mh3kifbi9ajsk6v0bb2br7r7b39y5-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/yahsdrzpfrfdyw3hxjf3fv17gv2m1xl3-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/c0vfgxfx0l12zsml8i45p5m1p2zfzzbl-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/npq2ab5xrlfdal3fa6a0v5aalc9jg4b2-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v37i4li10z5z79k9fgkm97i626iyka1s-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/zap529vl60z5mw8lbcx2zwdbvc6c89w0-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/i0qyp9rnsbgk9zvbz8ir9053xcs763rk-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/m02yr5s100asd7yw8ifyzv357nc1653m-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jxg9c8z9sg48pdljpzhh0l9xi6gil6fv-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5qr2rb1gcbxd1wf87a6677bqc8m8mm35-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vm2x9ah2gqzkvnzskwv2a50kp7xfwjjj-libSM-1.2.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0i0l5ya3jvcccfyc124hd5lh3sz7za74-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mwr4r6qsm6nrj2kdn7biaiv7wi8izp6l-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/pgk90ca341yz8x9y2lcvxsb1rdwv2szh-libbpf-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gjfckjq1hn7r89lnv253k5hb55ndr3jr-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/ycmidfcy668xcg1z3s4y1bf91yhww0dp-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/1d8mi9v2j7gv8g43fmsjjwqf9d9cbax6-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/shj33laf99qsnwjkb247ys0s5ki5cgjq-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y9hrn0mvsnrgfgdx1s1s428qp148d43k-libnftnl-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/pfy6zd8n21rdhgrra8wm3w2hmhgc18c0-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/p5k24b34453dxjmr6c89ix44v9kb6d5x-libassuan-2.5.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5w8m8vqdmfq67hvbhyc0jh1qvqn2ds96-libuv-1.45.0' from 'https://cache.nixos.org'...
copying path '/nix/store/72hwj6dppab2gh7kfaas027ljdn9y383-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vaj3vs87fligvv3grnci65hprlbnh87i-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/63qan6kabcjjjm9a5531mlplhaaximzd-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7d5wd5098zppm51l87h46v1ncln0spgr-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mwrzj6g25a7wwbwwqc6mw9dnl71g7xk0-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/z0f7vmyzh5c55zklhq07ygwaq4qlffrp-libpciaccess-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/kap249b8lr0si1xhj8yf4hpc4qsqc2fd-libtiff-4.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dml1bsf721skp07qakv3dxlvhkwknkxl-libxshmfence-1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/aki702vfh9q5h7m5aqxr9cia1qsvk80d-lvm2-2.03.21-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/rnrl4zcjcfxqmm982364hlpf3m83nx2m-freetype-2.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fnj41s59bfjqlxpnmj7xw636hhr4vr6m-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/i7p0xh2ljwddmrpdw30ff2n4h7wylhn1-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/fxadh2bk1lj4s6s5inwf3asp9isbd23m-nettle-3.9' from 'https://cache.nixos.org'...
copying path '/nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4' from 'https://cache.nixos.org'...
copying path '/nix/store/88qn9vl1dpjb3wy34bxjcjmmsscrc4gk-libxcb-1.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a0dg8ajzl7x58lci26742xwsnl2497db-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lpvam42l2yx5p9wwmmwfcc3xdgspib9w-libuv-1.45.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q0917lgc0psq9xkicbgd2k5wdakk1v84-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m3yf7yf3sj4xs0kxgw01niz89sk2cg1x-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/8mnhabg3pn8wdav75k0dfq1c79qr3asp-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/9g7za7rsf0jw25nirmcqmrq1y2shgxv2-libxshmfence-1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ga3qd7nwmcdlya5hqckjfl8fy42mh0nz-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3mqqrp79hxas6vv14p73wd6nbvwsk90m-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/f9kw43anjpb65qjl5wbrx3nmncmng2mj-openssl-3.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/g3gb5jydj9zvak3qpqjh4qnpfpx3vzvz-p11-kit-0.24.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8k6691smjpfxhwzg1gf7dxs84rb4rp6c-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/k5n5z95wdzzxj0m6q5plh7z8jh26smxk-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bklx1dn2skrxqzk68ccif0x5wcb8wkpn-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/nqzp9xjj5rdd615mkjwawp4xhkx1l8rp-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/icnxv92nczd6g3cz8hq1giaigwqsws37-libtiff-4.5.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qddld8nj8x4fx9s1j8jidrfch4a12v0d-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wvdaky3kx24blxdh1my6hysyp7lr55c6-gnupg-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n90mag2496mma9bcnb8861liby6bjrk0-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4qd8yrqrwzlckkfmiv75vdfzs2xf7xlr-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/h841f0bbj0l35ajnpplizzpgi0h2r445-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/nmgxgvgi4wll4c07hl0jafh3mafzvbjx-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cprbdvxmsv1zwsrn58d13fgcwja93kn8-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5i7b8n8a8ivyz5ianxig1m18pq6zmyzl-mesa-23.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jnc232bajx1cv7043l8rff4ga5ci0rx3-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/307kn3q97lj36gnmvdmk2wrnmk8adwgz-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/acil9kgyls9cl1aayb3fgyh6jaydqy8b-tpm2-tss-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w9c4lnqynvxwjy1ahz8ibw5bpsp0cv03-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s6vvaq8rvg660mf24qhdd6am9zx3qwgb-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ss7jjw2kl3w1k803hcjg98vkzysrq0zs-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zyspah33ds936rrnbyd6xjibrmihbr7l-freetype-2.13.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dmcarl47j3qijz07dlwasl7d0jdvsakm-unbound-1.17.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/l2z5945xj6kd6d80x1fnmfz6n3ygs0ia-util-linux-minimal-2.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vbvlb00dqa8i6zbwc2clqnji39bf1qss-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bbfj8l68x266vpa3my7b1jh5fz6rs50q-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hqcisr551f9fyzphppagpc7sxqrh7vdy-python3-3.10.11-env' from 'https://cache.nixos.org'...
copying path '/nix/store/5aa85hq44zhrk880yc78zaj05dbrjknn-xz-5.4.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mab120ipchq3kg8sb8nn9pwjcz9g0dv8-fontconfig-2.14.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/0zl3x9ggy4sdik97cgbijkalllmkw70b-xkeyboard-config-2.33' from 'https://cache.nixos.org'...
copying path '/nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4' from 'https://cache.nixos.org'...
copying path '/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3msz3d14yvwizkifp3raqlm3hwayrx1j-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/czn8ibb15qy385c5fgq3yprifr4zx8sc-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0sl5kcmqnik436s2v2wm5i3m6jm3zzgp-libtiff-4.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zfq6zbas8iwmhrvhnm58nj8z3n574ddh-dbus-1.14.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/r7zf54pwakyvirwl3z868mqbniggfwgw-libX11-1.8.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c2nk2wjgmqj5dilf46fxsrx6kabb33p1-fontconfig-2.14.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h3fl58hdgpgpripia88rkg5pp8w99hb7-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/9c2c736yc33z0n206dvr9zrgk4cly1cz-libXcomposite-0.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/fj33xyjc6ik97r1cb3qawyf1p9pqmg9j-libXfixes-6.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/40ga418idbllr0py41wkm725ancryrxw-libXrender-0.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/lcg2l4azvr47s4zpbxcpsbklz4dksdbd-gnutls-3.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yfkcwkmxr0xgvqzrd0k507zq7ix3m68d-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q2n0pi3s7ib1vs3hr1g9amr6z58dqw6i-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bb8jqjvjpi3dalyk9mf5kqrq2cdv80x5-libXi-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/yhy1wcfw5rl27rqzlbmv8007fl2g5y35-libxkbfile-1.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lqh03z66sp9mka0flja4z8f7kihw8ihj-libXft-2.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ycpq6lsdbackh8jzmdhicr15iwxclq9y-nss-3.79.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ayzqr9lry5fsmdl0mc6cgnkh85w0wbsy-openssl-3.0.9-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qp72lhfhnh5q3smb2p87z7zqsd1yg9jq-libXrandr-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wm6pmj1ycwk9hfbw93vrrc9pxshzikyj-libXScrnSaver-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/kdah7i2ba8dd5z4hvijvg2l08kzgqimw-icu4c-73.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/npj9qclcn8slz3vklizn7gdlaycxah7x-libXdamage-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/vk8wm4b9j3njdrgyav3bsf2mffnginl3-libXcursor-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/31yyy956djvafx92v9m6hfwn76cghzzx-libXinerama-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/2igfz5860v3fvrxlpdk5apzpbkhc7x2p-libXext-1.3.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g05rad0jjmz4r7n0c2pdz6ckqfajbs7h-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4cq1iiv8fzyjzhcxg258525fwardm8mv-libXrender-0.9.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4vdzi3z0nz3rg91zgxh08zj71rx7h77r-libXfixes-6.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zx5zc6l2fajrn1kb0qw45yyvacv4fn3l-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/cmsjp5cpcpgbp2m4ygz1br4zy1qwda6n-libXinerama-1.1.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/23fj8lbjdmfnhqw9v2pg72ib55y1w6jw-libXcursor-1.2.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lxalhqvj310z8srm2jlg6gdhc2099q0g-libXrandr-1.5.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/58wgdhpjjcg8r6inbgv6dbsk9kzcjb9a-curl-8.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wfvzazy04m5vz54xw6sbqvpx97d549f1-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lx995rkyqjlg1p2ywplrmg3nhyij5j57-libXtst-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/zy5ldkfhh7kvd18b4dpagm3awzknz1ag-libXft-2.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zspvjmlv43my4sqxw557w10g01bb8mjg-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6h8l57gdylr0yb8lijn0d3j8s30i7hhb-libXcomposite-0.4.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f9ii2qz6pqc54n9387fa6arklmj8q951-libXdamage-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8y9xb6j8z4bk4q15wiq0giyvkxa8sr61-libXi-1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5qp49d88hjfbikmrsbzkipyh69s07c2m-mesa-23.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jvadwgpvasy07pid8kg9ksszyrjdk03p-dbus-1.14.6' from 'https://cache.nixos.org'...
copying path '/nix/store/iy6mgp9apfmlghwwblfla88jsg4yn2zf-openssl-3.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7vqy5m58iz9kpds2xswjx2gknbq3bvps-dbus-1.14.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6c7gldf3gajxgwafdma342yly9ryw1lw-curl-8.1.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p5mjfg87999bgss9693cjy61c2br4467-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cw3vvzl0ql7s4hb7cw0fw1y60pz7wmlp-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6mxy42imfq6klir4gs74s7hghap0v788-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/jx6q4hbr293phigs8d9hzs9prsyff9zz-curl-8.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vdvn2s1iq7a0r8ykrfkb6qixdj4ndzkq-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
copying path '/nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3' from 'https://cache.nixos.org'...
copying path '/nix/store/234pnqsg835bnpwpvvcc6sra2ln5db2i-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/znwymja4qhc0w5adrrpvkxm4cr2kqiaq-VSCode_1.79.2_linux-x64.tar.gz.drv'...
copying path '/nix/store/1dyx7vs2isj2yl81ik2f3zxzwp3l233p-nodejs-18.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5yn341hq65053jfkj5cw4d3xmg8z90yw-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/67lcda9pla0kmqzabpl3nxxq7z6v4rr6-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0dlkl57qg0l063d4zdcrnw4pyrnzgf60-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/7sn7lqzj38xhblxbwikmm3pnxy41i6zp-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/kxm6ikh9p3931w8409nc1iis9wkhmqaf-glib-2.76.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/f03qgrz9l8ab3kksg2w7gc8ql7q03nf0-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/spl44ld2dp295p5y2s5c63lmaciz3x5l-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/gibp8yli4p6ylqyvqpf7k2vd803iwckp-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/llhi1lvny831p7wvzqgk254jvl64g355-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5hifxz2slc7pa5p6dr8l6d0b44s8vzrx-shared-mime-info-2.2' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.79.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/ls8rwajfgx80f5m7may2kz3sf6vx7229-code-url-handler.desktop.drv'...
100   134  100   134    0     0    411      0 --:--:-- --:--:-- --:--:--   412
copying path '/nix/store/wr7fslsrvl1ihnhdagp7hsb5sii3iwha-glib-2.76.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
/nix/store/zvkncjx1d9p17hsra69p13j4hxzmr2xg-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/2dg216cdxa7kpv2s207m7qn8a5rhkaxw-cups-2.4.3-lib' from 'https://cache.nixos.org'...
building '/nix/store/dv9b0lfkk35y3d41mq54fm11a3xnn97c-code.desktop.drv'...
copying path '/nix/store/acz51h2gp3sjn4gfray8llixs3xamhvn-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bzh50x048h0kkkpz2ygvabgmccg60p3n-libnotify-0.8.2' from 'https://cache.nixos.org'...
/nix/store/sp4wnkvbb4wrgdkpj7ycz2b9lz4zg335-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/sw5iz13q07rpjk4daf2c6fz6kvhc0w4p-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yvf9s71nkckxvr5p0szvim0cp43ybi9s-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/3j411mqlnk4a56cgvs706f5jsxayknc1-systemd-253.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0' from 'https://cache.nixos.org'...
100  128M  100  128M    0     0   109M      0  0:00:01  0:00:01 --:--:--  173M
copying path '/nix/store/zx2061slzpa57qbpy499h2wj7bh063qj-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xr6jp8fvs42dhprkqfrb5gwp41gs6747-cups-2.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/59y9qsg958knc0706rxamv2pbxp5rq2z-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2dawm0vpz814c04j0nng66raaczyz567-tracker-3.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v8g3ap7h4pgvbf1m0735asgzazqkaj4m-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7rilriaq340i59b10rxndhvj1vcphllv-librsvg-2.55.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6php9bki4zwi6v7mmwbiw33xfa6w7s8i-pango-1.50.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2kmq844giaxm08jq08nlh5p9fr1d6l18-at-spi2-core-2.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3xh0pkq5alxfjiplxvvxv8i1zvr1ljnd-pango-1.50.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zw05pdzn2hkpr1ddi3aidjb6lhymggjl-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kx164f6plmdd1d1nl6k3nkid6jh9bsm8-gtk+3-3.24.37' from 'https://cache.nixos.org'...
copying path '/nix/store/s01r7szpfprbgs98zan696f34zy8a73y-asar-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bd6mf6da2dni9b3iaa9qckgmvgzdn9cb-cups-2.4.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y42jj37x5zwfmxyrpqzazwkmhvj5mnp1-librsvg-2.55.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ik9495ryamq8kiq8lx1z81b46plw5rpz-gtk+3-3.24.37-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6jc2fswrh1vsxmc3m70jxyhsyn4980y8-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/33ngfcawsmawbgw2xq3ibdmxvnb6ah2c-vscode-1.79.2.drv'...
unpacking sources
unpacking source archive /nix/store/hflmjzkdp1xjak0q1mlldq7b74akh2jw-VSCode_1.79.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1686733210 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/chrome-sandbox
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libffmpeg.so
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libGLESv2.so
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/code
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/bin/code-tunnel
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libEGL.so
shrinking /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libvulkan.so.1
checking for references to /build/ in /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2...
patching script interpreter paths in /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/f4khhv85sp9qffyicshipv2n20lx8n8p-unzip-6.0/lib'),
          PosixPath('/nix/store/h3fl58hdgpgpripia88rkg5pp8w99hb7-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/p3jcivn7gg00ng8bgygpcygppkfzzcan-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/s01r7szpfprbgs98zan696f34zy8a73y-asar-3.2.0/lib'),
          PosixPath('/nix/store/6jc2fswrh1vsxmc3m70jxyhsyn4980y8-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/rxiqzbv027a3nfcczfls040xj77rgczc-die-hook/lib'),
          PosixPath('/nix/store/ik9495ryamq8kiq8lx1z81b46plw5rpz-gtk+3-3.24.37-dev/lib'),
          PosixPath('/nix/store/2kmq844giaxm08jq08nlh5p9fr1d6l18-at-spi2-core-2.48.0-dev/lib'),
          PosixPath('/nix/store/7vqy5m58iz9kpds2xswjx2gknbq3bvps-dbus-1.14.6-dev/lib'),
          PosixPath('/nix/store/2gk7dlw82lhwkmw9n6py6fpr7qamfyxh-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/f0zd16dwbv7picwnvxvd8iif91n0biwm-expat-2.5.0/lib'),
          PosixPath('/nix/store/zfq6zbas8iwmhrvhnm58nj8z3n574ddh-dbus-1.14.6-lib/lib'),
          PosixPath('/nix/store/jvadwgpvasy07pid8kg9ksszyrjdk03p-dbus-1.14.6/lib'),
          PosixPath('/nix/store/wr7fslsrvl1ihnhdagp7hsb5sii3iwha-glib-2.76.2-dev/lib'),
          PosixPath('/nix/store/chfcpqz4s4y3khd85ngfs65a2q9wcd51-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/k54w79m79x2hkc1i8ps7l4fry576dpvs-zlib-1.2.13/lib'),
          PosixPath('/nix/store/npq2ab5xrlfdal3fa6a0v5aalc9jg4b2-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/ddwa4irajwmi69qjbkd0k4gj4cyn5xsc-libffi-3.4.4/lib'),
          PosixPath('/nix/store/w3c52mgsr6did9d4xcff3rdl8w9hdbjx-gettext-0.21.1/lib'),
          PosixPath('/nix/store/y5qbvcd02l03dzbq524vlkjw0b1ak7is-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/kxm6ikh9p3931w8409nc1iis9wkhmqaf-glib-2.76.2-bin/lib'),
          PosixPath('/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib'),
          PosixPath('/nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0/lib'),
          PosixPath('/nix/store/zx2061slzpa57qbpy499h2wj7bh063qj-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/c2nk2wjgmqj5dilf46fxsrx6kabb33p1-fontconfig-2.14.0-dev/lib'),
          PosixPath('/nix/store/zyspah33ds936rrnbyd6xjibrmihbr7l-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/nlnm1gclhsidc663kj19h2skz5dbrb51-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/jniy9n8nlcl8qr3c5gyhf0a4zr50373g-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/hiyfgknrcqdkr4py2x8scfn3qya807dn-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/3n46hmdr1knn4kss7py3vi73q4b24pfs-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/lkd8wzdvyyppxxvb5332kkcjscbmwxgq-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/ws7n0v5x3m91b88ww6cicaw750hjn7jh-brotli-1.0.9/lib'),
          PosixPath('/nix/store/fnj41s59bfjqlxpnmj7xw636hhr4vr6m-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/ycmidfcy668xcg1z3s4y1bf91yhww0dp-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/rnrl4zcjcfxqmm982364hlpf3m83nx2m-freetype-2.13.0/lib'),
          PosixPath('/nix/store/mab120ipchq3kg8sb8nn9pwjcz9g0dv8-fontconfig-2.14.0-bin/lib'),
          PosixPath('/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib'),
          PosixPath('/nix/store/nqzp9xjj5rdd615mkjwawp4xhkx1l8rp-pixman-0.42.2/lib'),
          PosixPath('/nix/store/2igfz5860v3fvrxlpdk5apzpbkhc7x2p-libXext-1.3.4-dev/lib'),
          PosixPath('/nix/store/xrpp2qqfkkzwsc2kwf0lwgsb45qkw8vw-xorgproto-2021.5/lib'),
          PosixPath('/nix/store/raffinidbldy0d0sy72wh202x24qhikm-libXau-1.0.9-dev/lib'),
          PosixPath('/nix/store/5k557nwng8ml8g2jdnp2pr5ris9ca8n0-libXau-1.0.9/lib'),
          PosixPath('/nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4/lib'),
          PosixPath('/nix/store/4cq1iiv8fzyjzhcxg258525fwardm8mv-libXrender-0.9.10-dev/lib'),
          PosixPath('/nix/store/r7zf54pwakyvirwl3z868mqbniggfwgw-libX11-1.8.4-dev/lib'),
          PosixPath('/nix/store/88qn9vl1dpjb3wy34bxjcjmmsscrc4gk-libxcb-1.14-dev/lib'),
          PosixPath('/nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14/lib'),
          PosixPath('/nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib'),
          PosixPath('/nix/store/40ga418idbllr0py41wkm725ancryrxw-libXrender-0.9.10/lib'),
          PosixPath('/nix/store/3msz3d14yvwizkifp3raqlm3hwayrx1j-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/vbvlb00dqa8i6zbwc2clqnji39bf1qss-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/234pnqsg835bnpwpvvcc6sra2ln5db2i-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/cw3vvzl0ql7s4hb7cw0fw1y60pz7wmlp-libGL-1.6.0/lib'),
          PosixPath('/nix/store/g05rad0jjmz4r7n0c2pdz6ckqfajbs7h-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/p5mjfg87999bgss9693cjy61c2br4467-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/67lcda9pla0kmqzabpl3nxxq7z6v4rr6-cairo-1.16.0/lib'),
          PosixPath('/nix/store/rl9g246h5xjifghvl11gql3l1g315lb2-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/yk0xw06gq7hs291l5g9r4a7l00d5f8lp-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/v8g3ap7h4pgvbf1m0735asgzazqkaj4m-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/0sl5kcmqnik436s2v2wm5i3m6jm3zzgp-libtiff-4.5.0-dev/lib'),
          PosixPath('/nix/store/jr3mh3kifbi9ajsk6v0bb2br7r7b39y5-libdeflate-1.18/lib'),
          PosixPath('/nix/store/a0dg8ajzl7x58lci26742xwsnl2497db-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/63qan6kabcjjjm9a5531mlplhaaximzd-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/5qr2rb1gcbxd1wf87a6677bqc8m8mm35-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/5aa85hq44zhrk880yc78zaj05dbrjknn-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/iwm337bvpvqk8lbijszc6l92n928s3rd-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/vaz5x08kr132jcws790vrrr4lpflb2pb-xz-5.4.3/lib'),
          PosixPath('/nix/store/icnxv92nczd6g3cz8hq1giaigwqsws37-libtiff-4.5.0-bin/lib'),
          PosixPath('/nix/store/kap249b8lr0si1xhj8yf4hpc4qsqc2fd-libtiff-4.5.0/lib'),
          PosixPath('/nix/store/0dlkl57qg0l063d4zdcrnw4pyrnzgf60-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/pcwzznjdqchas11bwspp1zj1akhibdk0-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/ih9zabgfmrgwilwnccbqxijgsd0k8zmp-libICE-1.0.10-dev/lib'),
          PosixPath('/nix/store/23zdx5zdr9samzg6j33z00mkh8bks2yc-libICE-1.0.10/lib'),
          PosixPath('/nix/store/vm2x9ah2gqzkvnzskwv2a50kp7xfwjjj-libSM-1.2.3-dev/lib'),
          PosixPath('/nix/store/hn7z3hrzmskj35qcziisxj5nkvhz3qsq-libSM-1.2.3/lib'),
          PosixPath('/nix/store/6h8l57gdylr0yb8lijn0d3j8s30i7hhb-libXcomposite-0.4.5-dev/lib'),
          PosixPath('/nix/store/4vdzi3z0nz3rg91zgxh08zj71rx7h77r-libXfixes-6.0.0-dev/lib'),
          PosixPath('/nix/store/fj33xyjc6ik97r1cb3qawyf1p9pqmg9j-libXfixes-6.0.0/lib'),
          PosixPath('/nix/store/9c2c736yc33z0n206dvr9zrgk4cly1cz-libXcomposite-0.4.5/lib'),
          PosixPath('/nix/store/23fj8lbjdmfnhqw9v2pg72ib55y1w6jw-libXcursor-1.2.0-dev/lib'),
          PosixPath('/nix/store/vk8wm4b9j3njdrgyav3bsf2mffnginl3-libXcursor-1.2.0/lib'),
          PosixPath('/nix/store/f9ii2qz6pqc54n9387fa6arklmj8q951-libXdamage-1.1.5-dev/lib'),
          PosixPath('/nix/store/npj9qclcn8slz3vklizn7gdlaycxah7x-libXdamage-1.1.5/lib'),
          PosixPath('/nix/store/8y9xb6j8z4bk4q15wiq0giyvkxa8sr61-libXi-1.8-dev/lib'),
          PosixPath('/nix/store/bb8jqjvjpi3dalyk9mf5kqrq2cdv80x5-libXi-1.8/lib'),
          PosixPath('/nix/store/lxalhqvj310z8srm2jlg6gdhc2099q0g-libXrandr-1.5.2-dev/lib'),
          PosixPath('/nix/store/qp72lhfhnh5q3smb2p87z7zqsd1yg9jq-libXrandr-1.5.2/lib'),
          PosixPath('/nix/store/3xh0pkq5alxfjiplxvvxv8i1zvr1ljnd-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/sw5iz13q07rpjk4daf2c6fz6kvhc0w4p-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/32bjn123jlg291nwcrdirxpg6y666xhh-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/mcbfr7f8yf1d1yazbgllxss94gq07xzk-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/spl44ld2dp295p5y2s5c63lmaciz3x5l-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/zy5ldkfhh7kvd18b4dpagm3awzknz1ag-libXft-2.3.6-dev/lib'),
          PosixPath('/nix/store/lqh03z66sp9mka0flja4z8f7kihw8ihj-libXft-2.3.6/lib'),
          PosixPath('/nix/store/6php9bki4zwi6v7mmwbiw33xfa6w7s8i-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/yvf9s71nkckxvr5p0szvim0cp43ybi9s-pango-1.50.14/lib'),
          PosixPath('/nix/store/czn8ibb15qy385c5fgq3yprifr4zx8sc-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/bbfj8l68x266vpa3my7b1jh5fz6rs50q-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib'),
          PosixPath('/nix/store/v5bbcqa3a92rh8nkm5fc5x91djd6bbk6-wayland-protocols-1.31/lib'),
          PosixPath('/nix/store/cmsjp5cpcpgbp2m4ygz1br4zy1qwda6n-libXinerama-1.1.4-dev/lib'),
          PosixPath('/nix/store/31yyy956djvafx92v9m6hfwn76cghzzx-libXinerama-1.1.4/lib'),
          PosixPath('/nix/store/bd6mf6da2dni9b3iaa9qckgmvgzdn9cb-cups-2.4.3-dev/lib'),
          PosixPath('/nix/store/83j8d6q0vb0ffflnfxcwc0876vaqsbdy-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/c49rcc2gmgp7xfbirmfvnjfrkismhcri-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/2dg216cdxa7kpv2s207m7qn8a5rhkaxw-cups-2.4.3-lib/lib'),
          PosixPath('/nix/store/xr6jp8fvs42dhprkqfrb5gwp41gs6747-cups-2.4.3/lib'),
          PosixPath('/nix/store/kx164f6plmdd1d1nl6k3nkid6jh9bsm8-gtk+3-3.24.37/lib'),
          PosixPath('/nix/store/y42jj37x5zwfmxyrpqzazwkmhvj5mnp1-librsvg-2.55.1-dev/lib'),
          PosixPath('/nix/store/7rilriaq340i59b10rxndhvj1vcphllv-librsvg-2.55.1/lib'),
          PosixPath('/nix/store/lgapq71q5prr2b8ksz43wyxmk2bg83j9-patchelf-0.15.0/lib'),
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
          PosixPath('/nix/store/frxg2hvacachpkv3ywdpmfl5pl2yg5y6-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/vrhv7hg2jqvj78zd8xk42n70bf17i6hb-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/59y9qsg958knc0706rxamv2pbxp5rq2z-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/wm6pmj1ycwk9hfbw93vrrc9pxshzikyj-libXScrnSaver-1.2.3/lib'),
          PosixPath('/nix/store/9g7za7rsf0jw25nirmcqmrq1y2shgxv2-libxshmfence-1.3-dev/lib'),
          PosixPath('/nix/store/dml1bsf721skp07qakv3dxlvhkwknkxl-libxshmfence-1.3/lib'),
          PosixPath('/nix/store/2vwipws2crqcjxfzjyq9rjpk61iqf7pf-gcc-12.3.0/lib'),
          PosixPath('/nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/vaj3vs87fligvv3grnci65hprlbnh87i-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/v37i4li10z5z79k9fgkm97i626iyka1s-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/jxg9c8z9sg48pdljpzhh0l9xi6gil6fv-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/p9k0nnihp7xwwiiy4kj2h32rlvmd5pam-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/nmgxgvgi4wll4c07hl0jafh3mafzvbjx-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/3mqqrp79hxas6vv14p73wd6nbvwsk90m-nspr-4.35/lib'),
          PosixPath('/nix/store/ycpq6lsdbackh8jzmdhicr15iwxclq9y-nss-3.79.4-dev/lib'),
          PosixPath('/nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4/lib'),
          PosixPath('/nix/store/lx995rkyqjlg1p2ywplrmg3nhyij5j57-libXtst-1.2.3/lib'),
          PosixPath('/nix/store/yhy1wcfw5rl27rqzlbmv8007fl2g5y35-libxkbfile-1.1.0-dev/lib'),
          PosixPath('/nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0/lib'),
          PosixPath('/nix/store/r2l0lpqhs0gqmg1i9cmf6mqzwmkjfjk7-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/s1z4z9kk3lri6qngvb5ndf61kzj0gaaw-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/gd99cp5iaz6ww5g31rklr4c5hf96a89x-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/ykzqv6i5z0m8hwlqg0gjgn1jw021g74q-attr-2.5.1/lib'),
          PosixPath('/nix/store/gikhkiv7kgs3klqi0f73mhcb6iqy4wh4-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/fj8sfd8c5gw09k9w6ziysnkskpr192yx-libcap-2.69/lib'),
          PosixPath('/nix/store/3j411mqlnk4a56cgvs706f5jsxayknc1-systemd-253.3-dev/lib'),
          PosixPath('/nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib'),
          PosixPath('/nix/store/zw05pdzn2hkpr1ddi3aidjb6lhymggjl-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/bzh50x048h0kkkpz2ygvabgmccg60p3n-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/l2z5945xj6kd6d80x1fnmfz6n3ygs0ia-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/az7gsqygpmb6anaq6k2j38wih1m6s14r-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/sh2v8sbg0g3nrwh1dhj2ngzyziamqf86-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/ss7jjw2kl3w1k803hcjg98vkzysrq0zs-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/cprbdvxmsv1zwsrn58d13fgcwja93kn8-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/8mnhabg3pn8wdav75k0dfq1c79qr3asp-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/5qp49d88hjfbikmrsbzkipyh69s07c2m-mesa-23.1.1-dev/lib'),
          PosixPath('/nix/store/zspvjmlv43my4sqxw557w10g01bb8mjg-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/zx5zc6l2fajrn1kb0qw45yyvacv4fn3l-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/5i7b8n8a8ivyz5ianxig1m18pq6zmyzl-mesa-23.1.1/lib'),
          PosixPath('/nix/store/f4khhv85sp9qffyicshipv2n20lx8n8p-unzip-6.0/lib'),
          PosixPath('/nix/store/h3fl58hdgpgpripia88rkg5pp8w99hb7-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/p3jcivn7gg00ng8bgygpcygppkfzzcan-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/s01r7szpfprbgs98zan696f34zy8a73y-asar-3.2.0/lib'),
          PosixPath('/nix/store/6jc2fswrh1vsxmc3m70jxyhsyn4980y8-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/rxiqzbv027a3nfcczfls040xj77rgczc-die-hook/lib'),
          PosixPath('/nix/store/ik9495ryamq8kiq8lx1z81b46plw5rpz-gtk+3-3.24.37-dev/lib'),
          PosixPath('/nix/store/2kmq844giaxm08jq08nlh5p9fr1d6l18-at-spi2-core-2.48.0-dev/lib'),
          PosixPath('/nix/store/7vqy5m58iz9kpds2xswjx2gknbq3bvps-dbus-1.14.6-dev/lib'),
          PosixPath('/nix/store/2gk7dlw82lhwkmw9n6py6fpr7qamfyxh-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/f0zd16dwbv7picwnvxvd8iif91n0biwm-expat-2.5.0/lib'),
          PosixPath('/nix/store/zfq6zbas8iwmhrvhnm58nj8z3n574ddh-dbus-1.14.6-lib/lib'),
          PosixPath('/nix/store/jvadwgpvasy07pid8kg9ksszyrjdk03p-dbus-1.14.6/lib'),
          PosixPath('/nix/store/wr7fslsrvl1ihnhdagp7hsb5sii3iwha-glib-2.76.2-dev/lib'),
          PosixPath('/nix/store/chfcpqz4s4y3khd85ngfs65a2q9wcd51-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/k54w79m79x2hkc1i8ps7l4fry576dpvs-zlib-1.2.13/lib'),
          PosixPath('/nix/store/npq2ab5xrlfdal3fa6a0v5aalc9jg4b2-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/ddwa4irajwmi69qjbkd0k4gj4cyn5xsc-libffi-3.4.4/lib'),
          PosixPath('/nix/store/w3c52mgsr6did9d4xcff3rdl8w9hdbjx-gettext-0.21.1/lib'),
          PosixPath('/nix/store/y5qbvcd02l03dzbq524vlkjw0b1ak7is-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/kxm6ikh9p3931w8409nc1iis9wkhmqaf-glib-2.76.2-bin/lib'),
          PosixPath('/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib'),
          PosixPath('/nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0/lib'),
          PosixPath('/nix/store/zx2061slzpa57qbpy499h2wj7bh063qj-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/c2nk2wjgmqj5dilf46fxsrx6kabb33p1-fontconfig-2.14.0-dev/lib'),
          PosixPath('/nix/store/zyspah33ds936rrnbyd6xjibrmihbr7l-freetype-2.13.0-dev/lib'),
          PosixPath('/nix/store/nlnm1gclhsidc663kj19h2skz5dbrb51-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/jniy9n8nlcl8qr3c5gyhf0a4zr50373g-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/hiyfgknrcqdkr4py2x8scfn3qya807dn-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/3n46hmdr1knn4kss7py3vi73q4b24pfs-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/lkd8wzdvyyppxxvb5332kkcjscbmwxgq-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/ws7n0v5x3m91b88ww6cicaw750hjn7jh-brotli-1.0.9/lib'),
          PosixPath('/nix/store/fnj41s59bfjqlxpnmj7xw636hhr4vr6m-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/ycmidfcy668xcg1z3s4y1bf91yhww0dp-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/rnrl4zcjcfxqmm982364hlpf3m83nx2m-freetype-2.13.0/lib'),
          PosixPath('/nix/store/mab120ipchq3kg8sb8nn9pwjcz9g0dv8-fontconfig-2.14.0-bin/lib'),
          PosixPath('/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib'),
          PosixPath('/nix/store/nqzp9xjj5rdd615mkjwawp4xhkx1l8rp-pixman-0.42.2/lib'),
          PosixPath('/nix/store/2igfz5860v3fvrxlpdk5apzpbkhc7x2p-libXext-1.3.4-dev/lib'),
          PosixPath('/nix/store/xrpp2qqfkkzwsc2kwf0lwgsb45qkw8vw-xorgproto-2021.5/lib'),
          PosixPath('/nix/store/raffinidbldy0d0sy72wh202x24qhikm-libXau-1.0.9-dev/lib'),
          PosixPath('/nix/store/5k557nwng8ml8g2jdnp2pr5ris9ca8n0-libXau-1.0.9/lib'),
          PosixPath('/nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4/lib'),
          PosixPath('/nix/store/4cq1iiv8fzyjzhcxg258525fwardm8mv-libXrender-0.9.10-dev/lib'),
          PosixPath('/nix/store/r7zf54pwakyvirwl3z868mqbniggfwgw-libX11-1.8.4-dev/lib'),
          PosixPath('/nix/store/88qn9vl1dpjb3wy34bxjcjmmsscrc4gk-libxcb-1.14-dev/lib'),
          PosixPath('/nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14/lib'),
          PosixPath('/nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib'),
          PosixPath('/nix/store/40ga418idbllr0py41wkm725ancryrxw-libXrender-0.9.10/lib'),
          PosixPath('/nix/store/3msz3d14yvwizkifp3raqlm3hwayrx1j-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/vbvlb00dqa8i6zbwc2clqnji39bf1qss-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/234pnqsg835bnpwpvvcc6sra2ln5db2i-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/cw3vvzl0ql7s4hb7cw0fw1y60pz7wmlp-libGL-1.6.0/lib'),
          PosixPath('/nix/store/g05rad0jjmz4r7n0c2pdz6ckqfajbs7h-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/p5mjfg87999bgss9693cjy61c2br4467-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/67lcda9pla0kmqzabpl3nxxq7z6v4rr6-cairo-1.16.0/lib'),
          PosixPath('/nix/store/rl9g246h5xjifghvl11gql3l1g315lb2-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/yk0xw06gq7hs291l5g9r4a7l00d5f8lp-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/v8g3ap7h4pgvbf1m0735asgzazqkaj4m-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/0sl5kcmqnik436s2v2wm5i3m6jm3zzgp-libtiff-4.5.0-dev/lib'),
          PosixPath('/nix/store/jr3mh3kifbi9ajsk6v0bb2br7r7b39y5-libdeflate-1.18/lib'),
          PosixPath('/nix/store/a0dg8ajzl7x58lci26742xwsnl2497db-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/63qan6kabcjjjm9a5531mlplhaaximzd-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/5qr2rb1gcbxd1wf87a6677bqc8m8mm35-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/5aa85hq44zhrk880yc78zaj05dbrjknn-xz-5.4.3-dev/lib'),
          PosixPath('/nix/store/iwm337bvpvqk8lbijszc6l92n928s3rd-xz-5.4.3-bin/lib'),
          PosixPath('/nix/store/vaz5x08kr132jcws790vrrr4lpflb2pb-xz-5.4.3/lib'),
          PosixPath('/nix/store/icnxv92nczd6g3cz8hq1giaigwqsws37-libtiff-4.5.0-bin/lib'),
          PosixPath('/nix/store/kap249b8lr0si1xhj8yf4hpc4qsqc2fd-libtiff-4.5.0/lib'),
          PosixPath('/nix/store/0dlkl57qg0l063d4zdcrnw4pyrnzgf60-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/pcwzznjdqchas11bwspp1zj1akhibdk0-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/ih9zabgfmrgwilwnccbqxijgsd0k8zmp-libICE-1.0.10-dev/lib'),
          PosixPath('/nix/store/23zdx5zdr9samzg6j33z00mkh8bks2yc-libICE-1.0.10/lib'),
          PosixPath('/nix/store/vm2x9ah2gqzkvnzskwv2a50kp7xfwjjj-libSM-1.2.3-dev/lib'),
          PosixPath('/nix/store/hn7z3hrzmskj35qcziisxj5nkvhz3qsq-libSM-1.2.3/lib'),
          PosixPath('/nix/store/6h8l57gdylr0yb8lijn0d3j8s30i7hhb-libXcomposite-0.4.5-dev/lib'),
          PosixPath('/nix/store/4vdzi3z0nz3rg91zgxh08zj71rx7h77r-libXfixes-6.0.0-dev/lib'),
          PosixPath('/nix/store/fj33xyjc6ik97r1cb3qawyf1p9pqmg9j-libXfixes-6.0.0/lib'),
          PosixPath('/nix/store/9c2c736yc33z0n206dvr9zrgk4cly1cz-libXcomposite-0.4.5/lib'),
          PosixPath('/nix/store/23fj8lbjdmfnhqw9v2pg72ib55y1w6jw-libXcursor-1.2.0-dev/lib'),
          PosixPath('/nix/store/vk8wm4b9j3njdrgyav3bsf2mffnginl3-libXcursor-1.2.0/lib'),
          PosixPath('/nix/store/f9ii2qz6pqc54n9387fa6arklmj8q951-libXdamage-1.1.5-dev/lib'),
          PosixPath('/nix/store/npj9qclcn8slz3vklizn7gdlaycxah7x-libXdamage-1.1.5/lib'),
          PosixPath('/nix/store/8y9xb6j8z4bk4q15wiq0giyvkxa8sr61-libXi-1.8-dev/lib'),
          PosixPath('/nix/store/bb8jqjvjpi3dalyk9mf5kqrq2cdv80x5-libXi-1.8/lib'),
          PosixPath('/nix/store/lxalhqvj310z8srm2jlg6gdhc2099q0g-libXrandr-1.5.2-dev/lib'),
          PosixPath('/nix/store/qp72lhfhnh5q3smb2p87z7zqsd1yg9jq-libXrandr-1.5.2/lib'),
          PosixPath('/nix/store/3xh0pkq5alxfjiplxvvxv8i1zvr1ljnd-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/sw5iz13q07rpjk4daf2c6fz6kvhc0w4p-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/32bjn123jlg291nwcrdirxpg6y666xhh-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/mcbfr7f8yf1d1yazbgllxss94gq07xzk-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/spl44ld2dp295p5y2s5c63lmaciz3x5l-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/zy5ldkfhh7kvd18b4dpagm3awzknz1ag-libXft-2.3.6-dev/lib'),
          PosixPath('/nix/store/lqh03z66sp9mka0flja4z8f7kihw8ihj-libXft-2.3.6/lib'),
          PosixPath('/nix/store/6php9bki4zwi6v7mmwbiw33xfa6w7s8i-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/yvf9s71nkckxvr5p0szvim0cp43ybi9s-pango-1.50.14/lib'),
          PosixPath('/nix/store/czn8ibb15qy385c5fgq3yprifr4zx8sc-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/bbfj8l68x266vpa3my7b1jh5fz6rs50q-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib'),
          PosixPath('/nix/store/v5bbcqa3a92rh8nkm5fc5x91djd6bbk6-wayland-protocols-1.31/lib'),
          PosixPath('/nix/store/cmsjp5cpcpgbp2m4ygz1br4zy1qwda6n-libXinerama-1.1.4-dev/lib'),
          PosixPath('/nix/store/31yyy956djvafx92v9m6hfwn76cghzzx-libXinerama-1.1.4/lib'),
          PosixPath('/nix/store/bd6mf6da2dni9b3iaa9qckgmvgzdn9cb-cups-2.4.3-dev/lib'),
          PosixPath('/nix/store/83j8d6q0vb0ffflnfxcwc0876vaqsbdy-gmp-with-cxx-6.2.1-dev/lib'),
          PosixPath('/nix/store/c49rcc2gmgp7xfbirmfvnjfrkismhcri-gmp-with-cxx-6.2.1/lib'),
          PosixPath('/nix/store/2dg216cdxa7kpv2s207m7qn8a5rhkaxw-cups-2.4.3-lib/lib'),
          PosixPath('/nix/store/xr6jp8fvs42dhprkqfrb5gwp41gs6747-cups-2.4.3/lib'),
          PosixPath('/nix/store/kx164f6plmdd1d1nl6k3nkid6jh9bsm8-gtk+3-3.24.37/lib'),
          PosixPath('/nix/store/y42jj37x5zwfmxyrpqzazwkmhvj5mnp1-librsvg-2.55.1-dev/lib'),
          PosixPath('/nix/store/7rilriaq340i59b10rxndhvj1vcphllv-librsvg-2.55.1/lib'),
          PosixPath('/nix/store/lgapq71q5prr2b8ksz43wyxmk2bg83j9-patchelf-0.15.0/lib'),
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
          PosixPath('/nix/store/frxg2hvacachpkv3ywdpmfl5pl2yg5y6-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/vrhv7hg2jqvj78zd8xk42n70bf17i6hb-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/59y9qsg958knc0706rxamv2pbxp5rq2z-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/wm6pmj1ycwk9hfbw93vrrc9pxshzikyj-libXScrnSaver-1.2.3/lib'),
          PosixPath('/nix/store/9g7za7rsf0jw25nirmcqmrq1y2shgxv2-libxshmfence-1.3-dev/lib'),
          PosixPath('/nix/store/dml1bsf721skp07qakv3dxlvhkwknkxl-libxshmfence-1.3/lib'),
          PosixPath('/nix/store/2vwipws2crqcjxfzjyq9rjpk61iqf7pf-gcc-12.3.0/lib'),
          PosixPath('/nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/vaj3vs87fligvv3grnci65hprlbnh87i-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/v37i4li10z5z79k9fgkm97i626iyka1s-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/jxg9c8z9sg48pdljpzhh0l9xi6gil6fv-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/p9k0nnihp7xwwiiy4kj2h32rlvmd5pam-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/nmgxgvgi4wll4c07hl0jafh3mafzvbjx-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/3mqqrp79hxas6vv14p73wd6nbvwsk90m-nspr-4.35/lib'),
          PosixPath('/nix/store/ycpq6lsdbackh8jzmdhicr15iwxclq9y-nss-3.79.4-dev/lib'),
          PosixPath('/nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4/lib'),
          PosixPath('/nix/store/lx995rkyqjlg1p2ywplrmg3nhyij5j57-libXtst-1.2.3/lib'),
          PosixPath('/nix/store/yhy1wcfw5rl27rqzlbmv8007fl2g5y35-libxkbfile-1.1.0-dev/lib'),
          PosixPath('/nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0/lib'),
          PosixPath('/nix/store/r2l0lpqhs0gqmg1i9cmf6mqzwmkjfjk7-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/s1z4z9kk3lri6qngvb5ndf61kzj0gaaw-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/gd99cp5iaz6ww5g31rklr4c5hf96a89x-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/ykzqv6i5z0m8hwlqg0gjgn1jw021g74q-attr-2.5.1/lib'),
          PosixPath('/nix/store/gikhkiv7kgs3klqi0f73mhcb6iqy4wh4-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/fj8sfd8c5gw09k9w6ziysnkskpr192yx-libcap-2.69/lib'),
          PosixPath('/nix/store/3j411mqlnk4a56cgvs706f5jsxayknc1-systemd-253.3-dev/lib'),
          PosixPath('/nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib'),
          PosixPath('/nix/store/zw05pdzn2hkpr1ddi3aidjb6lhymggjl-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/bzh50x048h0kkkpz2ygvabgmccg60p3n-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/l2z5945xj6kd6d80x1fnmfz6n3ygs0ia-util-linux-minimal-2.39-dev/lib'),
          PosixPath('/nix/store/az7gsqygpmb6anaq6k2j38wih1m6s14r-util-linux-minimal-2.39-bin/lib'),
          PosixPath('/nix/store/sh2v8sbg0g3nrwh1dhj2ngzyziamqf86-util-linux-minimal-2.39-lib/lib'),
          PosixPath('/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/ss7jjw2kl3w1k803hcjg98vkzysrq0zs-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/cprbdvxmsv1zwsrn58d13fgcwja93kn8-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/8mnhabg3pn8wdav75k0dfq1c79qr3asp-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/5qp49d88hjfbikmrsbzkipyh69s07c2m-mesa-23.1.1-dev/lib'),
          PosixPath('/nix/store/zspvjmlv43my4sqxw557w10g01bb8mjg-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/zx5zc6l2fajrn1kb0qw45yyvacv4fn3l-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/5i7b8n8a8ivyz5ianxig1m18pq6zmyzl-mesa-23.1.1/lib')],
 'paths': [PosixPath('/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib'),
                          PosixPath('/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib'),
                          PosixPath('/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib')]}
setting interpreter of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib:/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib:/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib:/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib
    libXext.so.6 -> found: /nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4/lib
    libxcb.so.1 -> found: /nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib:/nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4/lib:/nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/code
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/code
    libffmpeg.so -> found: /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgio-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libnss3.so -> found: /nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4/lib
    libnssutil3.so -> found: /nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4/lib
    libsmime3.so -> found: /nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4/lib
    libnspr4.so -> found: /nix/store/3mqqrp79hxas6vv14p73wd6nbvwsk90m-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0/lib
    libdbus-1.so.3 -> found: /nix/store/zfq6zbas8iwmhrvhnm58nj8z3n574ddh-dbus-1.14.6-lib/lib
    libdrm.so.2 -> found: /nix/store/8mnhabg3pn8wdav75k0dfq1c79qr3asp-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/kx164f6plmdd1d1nl6k3nkid6jh9bsm8-gtk+3-3.24.37/lib
    libpango-1.0.so.0 -> found: /nix/store/yvf9s71nkckxvr5p0szvim0cp43ybi9s-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/67lcda9pla0kmqzabpl3nxxq7z6v4rr6-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib
    libXcomposite.so.1 -> found: /nix/store/9c2c736yc33z0n206dvr9zrgk4cly1cz-libXcomposite-0.4.5/lib
    libXdamage.so.1 -> found: /nix/store/npj9qclcn8slz3vklizn7gdlaycxah7x-libXdamage-1.1.5/lib
    libXext.so.6 -> found: /nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4/lib
    libXfixes.so.3 -> found: /nix/store/fj33xyjc6ik97r1cb3qawyf1p9pqmg9j-libXfixes-6.0.0/lib
    libXrandr.so.2 -> found: /nix/store/qp72lhfhnh5q3smb2p87z7zqsd1yg9jq-libXrandr-1.5.2/lib
    libgbm.so.1 -> found: /nix/store/5i7b8n8a8ivyz5ianxig1m18pq6zmyzl-mesa-23.1.1/lib
    libexpat.so.1 -> found: /nix/store/f0zd16dwbv7picwnvxvd8iif91n0biwm-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14/lib
    libxkbcommon.so.0 -> found: /nix/store/yfkcwkmxr0xgvqzrd0k507zq7ix3m68d-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/p9k0nnihp7xwwiiy4kj2h32rlvmd5pam-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib:/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib:/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib:/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib:/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode:/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib:/nix/store/n4ylys70dql42g8f0mzv244bjgqff8xc-nss-3.79.4/lib:/nix/store/3mqqrp79hxas6vv14p73wd6nbvwsk90m-nspr-4.35/lib:/nix/store/dy0am8lkd08ngrqq36jvg5sl709hd2vp-at-spi2-core-2.48.0/lib:/nix/store/zfq6zbas8iwmhrvhnm58nj8z3n574ddh-dbus-1.14.6-lib/lib:/nix/store/8mnhabg3pn8wdav75k0dfq1c79qr3asp-libdrm-2.4.115/lib:/nix/store/kx164f6plmdd1d1nl6k3nkid6jh9bsm8-gtk+3-3.24.37/lib:/nix/store/yvf9s71nkckxvr5p0szvim0cp43ybi9s-pango-1.50.14/lib:/nix/store/67lcda9pla0kmqzabpl3nxxq7z6v4rr6-cairo-1.16.0/lib:/nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib:/nix/store/9c2c736yc33z0n206dvr9zrgk4cly1cz-libXcomposite-0.4.5/lib:/nix/store/npj9qclcn8slz3vklizn7gdlaycxah7x-libXdamage-1.1.5/lib:/nix/store/zdhrf49df04hh209hw4m8pwbddhp5vyb-libXext-1.3.4/lib:/nix/store/fj33xyjc6ik97r1cb3qawyf1p9pqmg9j-libXfixes-6.0.0/lib:/nix/store/qp72lhfhnh5q3smb2p87z7zqsd1yg9jq-libXrandr-1.5.2/lib:/nix/store/5i7b8n8a8ivyz5ianxig1m18pq6zmyzl-mesa-23.1.1/lib:/nix/store/f0zd16dwbv7picwnvxvd8iif91n0biwm-expat-2.5.0/lib:/nix/store/sdm5rg74z2rwzp9a84q5x7xgwqxddyyd-libxcb-1.14/lib:/nix/store/yfkcwkmxr0xgvqzrd0k507zq7ix3m68d-libxkbcommon-1.5.0/lib:/nix/store/p9k0nnihp7xwwiiy4kj2h32rlvmd5pam-alsa-lib-1.2.9/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib:/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib:/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib:/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib:/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib:/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/k54w79m79x2hkc1i8ps7l4fry576dpvs-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib:/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib:/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib:/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib:/nix/store/k54w79m79x2hkc1i8ps7l4fry576dpvs-zlib-1.2.13/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib:/nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib
    libxkbfile.so.1 -> found: /nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib:/nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib:/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgobject-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libglib-2.0.so.0 -> found: /nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/myp64pysf1ijb9y7z39b74bsrcz4yb4i-libsecret-0.20.5/lib:/nix/store/sxzpfcldisjqlgq8mm7435yz4bmbaalb-glib-2.76.2/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/k54w79m79x2hkc1i8ps7l4fry576dpvs-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib:/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib:/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib:/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib:/nix/store/k54w79m79x2hkc1i8ps7l4fry576dpvs-zlib-1.2.13/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib:/nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib
    libxkbfile.so.1 -> found: /nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0/lib
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/wcqi0dshizby7qpabjv2axgyvv7x2arl-libX11-1.8.4/lib:/nix/store/wcxy1vmxk2mci0fg4lmpsn6y5zvvc45m-libxkbfile-1.1.0/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-encrypt/build/Release/vscode-encrypt-native.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2/lib/vscode/bin/code-tunnel
    libgcc_s.so.1 -> found: /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/8pbr7x6wh765mg43zs0p70gsaavmbbh7-systemd-253.3/lib:/nix/store/gvhgdpg4xx3zxpkyxaxcmxhxz9nm26yq-fontconfig-2.14.0-lib/lib:/nix/store/hyramyz668wdikb46665nmmfjmd50mv6-libdbusmenu-glib-16.04.0/lib:/nix/store/ky1g6ylzr2m4bq8fy0gzrnqmjr6948k5-wayland-1.22.0/lib:/nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/hm2nkd08yp4gw16g5nqm6dnfycz1p40b-vscode-1.79.2
```
