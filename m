From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.82.0 -> 1.82.1
Date: Thu, 14 Sep 2023 00:29:46 +0000
Message-ID: <255042.c1718483945@nixpkgs.nixlore.dev>
In-Reply-To: <255042@nixpkgs.nixlore.dev>
References: <255042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255042#issuecomment-1718483945
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build was successful! Marking this PR as ready for review.

Complete build log
```
> nix-build -A vscode
these 4 derivations will be built:
  /nix/store/5q1aprr537rnjfabiy6l9xyz06qj3idx-code-url-handler.desktop.drv
  /nix/store/nnpc09hr4iyydz0xidjp1vpfmjfi8jzd-VSCode_1.82.1_linux-x64.tar.gz.drv
  /nix/store/s1ncb4s1qrkgkbjxzrg4a067n5x0dcgq-code.desktop.drv
  /nix/store/dyp82qa5gz36j2dv0666wp0wmbifwmcs-vscode-1.82.1.drv
these 224 paths will be fetched (97.93 MiB download, 559.53 MiB unpacked):
  /nix/store/7kir90rk6clsih6fix7231lfsfy033i1-alsa-lib-1.2.9
  /nix/store/4d6al51zzbnshshgf4f6jy9mi03q93ah-alsa-lib-1.2.9-dev
  /nix/store/7i8akvhiyjfs8v6kj8298drxffynx56k-alsa-topology-conf-1.2.5.1
  /nix/store/66hlvqib21rfgklm3gjxyhwzbprxvjhp-alsa-ucm-conf-1.2.9
  /nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3
  /nix/store/cz76d5si1cb7h2yp4pslglgrj48sn1jf-at-spi2-core-2.48.3-dev
  /nix/store/nlyr2zqm7qfrx931wgqpsmcgi8hj0wan-attr-2.5.1-bin
  /nix/store/igf8jn1lmd39wrzlpn83r23nga0jr1bh-attr-2.5.1-dev
  /nix/store/pf39x2qbcv6ii8dd5i3dd34pqfnfkmja-audit-3.1.2
  /nix/store/854jgmh4dla7i0d33h901d6vhwd1p4xs-auto-patchelf-hook
  /nix/store/mnd23b8pb12mkc4fzvh3pdh23b5blxij-avahi-0.8
  /nix/store/r4a8waqi90mmwafz86cj012h81smng3d-binutils-wrapper-2.40
  /nix/store/vqi5agyn2zxn8j67r763camqqnnpv3kl-bzip2-1.0.8-dev
  /nix/store/xzj3caxycdqz6ghpj5mi99pnzm7d4if0-cairo-1.16.0
  /nix/store/1ri6xlkmhy9m4xsz8ys9bq4js6jjkh86-cairo-1.16.0-dev
  /nix/store/mwfa6k7pfj1qjcjjn8s4x7ckx884b4ac-cryptsetup-2.6.1
  /nix/store/ah2slqhlnzvv92wa87i08msm9d7dv8zx-cups-2.4.6
  /nix/store/3awj0g759zfkgxcvnrydhna6s5aif3zw-cups-2.4.6-dev
  /nix/store/4a60431549mzjgcf9k3rh93zq3f19cpc-cups-2.4.6-lib
  /nix/store/0ggch89pma24khn58igamvhmbvdqn4iw-curl-8.2.1
  /nix/store/sm03c1l9sjbkn674lsa8v66b2iv6bk6z-curl-8.2.1-bin
  /nix/store/gvsf6nc81hlli9s8mnk0mkgz1awav9d3-curl-8.2.1-dev
  /nix/store/87mp44lcwgm035f1b5zc9nwyyxs77pxm-curl-8.2.1-man
  /nix/store/2k111sb2cjzq9phi6la5kw7z7sc1gbrg-db-4.8.30
  /nix/store/2g5287nbipd9xr1mqjp1m9pmg292nhal-dbus-1.14.8
  /nix/store/h3m24d406gpfgnr2v2hkip46x721rir7-dbus-1.14.8-dev
  /nix/store/n3gqczwmv85566q3xq19w5i1y3p9935x-dbus-1.14.8-lib
  /nix/store/qacmq3399l9ncy3fjlp0kl6sir1wk0ih-dconf-0.40.0-lib
  /nix/store/bkp6kqv0yy0zqfxrnd467mwc2g96kdn2-dejavu-fonts-minimal-2.37
  /nix/store/47xwfmvr5dbh0jkidallgfzhmhr3jwkv-desktop-file-utils-0.26
  /nix/store/l9hwh1j724z9hagdqcg3gkd8myms5zqf-die-hook
  /nix/store/zb8w1ic4inxgxchlnwvwxg9vkbx08xz6-dns-root-data-2019-01-11
  /nix/store/64dq8b702ncczkffv7biv34vwax5j61f-electron-asar-3.2.4
  /nix/store/s39n4kcc48ks8jixgsk2izi9h7lrxgqa-elfutils-0.189
  /nix/store/vydzy74yybdsxydxzjp11kwd9ajf25ll-expand-response-params
  /nix/store/xvhhciclxnwsld0989079iwz1i003lmc-expat-2.5.0-dev
  /nix/store/agig39clzgzf9bgc9x6bs8dwjz38bqjk-fontconfig-2.14.2
  /nix/store/zxqk02lzmvgx1ggrbx2c0nvzjv73mi2k-fontconfig-2.14.2-bin
  /nix/store/fpiv0rrq050sqmaqm0jpryjn1zfi4aga-fontconfig-2.14.2-dev
  /nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib
  /nix/store/4c998w5xzfsllg9ql512d79awgch7prj-freetype-2.13.1
  /nix/store/lbihgbn4b189fqr4clwy3is7fxqywmrw-freetype-2.13.1-dev
  /nix/store/7l2ljrlaz2isza2z32l8lr5gqdclqj52-fribidi-1.0.13
  /nix/store/xb8cp4fdy7yk1s3s3xa3nahmwimq71gb-fribidi-1.0.13-dev
  /nix/store/6828n61l9rnhss1ykp7hz5vnwmgpnany-gdk-pixbuf-2.42.10
  /nix/store/1904ljw3dyipyhd6zylarhyqjnvxmyid-gdk-pixbuf-2.42.10-dev
  /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4
  /nix/store/4z85925nggvjiqj8p8vkib5wrzs5r1pp-glib-2.76.4-bin
  /nix/store/9i7hx6igi4wqqyyr046jlg2wwnv79rni-glib-2.76.4-dev
  /nix/store/is9aph6vgc3npbir2d01ql5nx5hvbgpi-glibc-iconv-2.37
  /nix/store/1qq748gdkykzykkxmi1kgpajnv27r92r-gmp-with-cxx-6.3.0
  /nix/store/sq2hi9s92j4jdfpfbplyxhy2ba3sb9jk-gmp-with-cxx-6.3.0-dev
  /nix/store/7532iq3clbwp4qd7nqdayc9bsb0hfd9j-gnupg-2.4.1
  /nix/store/0c7pj47zzhlgklm4v8jlykkiq3a92lm0-gnutls-3.8.1
  /nix/store/5dg50lpz358zl6f3jya9jx7mqiihggyd-gobject-introspection-1.76.1
  /nix/store/imhyvbpd6a4h849nmddsl8fphdxnhkc6-graphite2-1.3.14
  /nix/store/dqsip0hxvadgdwaplix8zwi77hqbxqpl-graphite2-1.3.14-dev
  /nix/store/q67xa2v6b30q9lqvj577fml5bzpp6vpr-gsettings-desktop-schemas-44.0
  /nix/store/90v3wqw9rc0m9kj2kd322dq9ijkpn1cv-gtk+3-3.24.38
  /nix/store/h6363ljhqxayzxcnix6l74km99kwf8j4-gtk+3-3.24.38-dev
  /nix/store/rb0nbjxrj32k7gcbsqihwq1gq6qlv1li-harfbuzz-7.3.0
  /nix/store/ws6zg7f1xnz5cxfs03f9y3fflcm5wvm8-harfbuzz-7.3.0-dev
  /nix/store/kir66dxqcpx2y317f9r48b08d84djp7q-hwdata-0.373
  /nix/store/zswmb1194y2qi67afq992jcj4rpqcdqg-icu4c-73.2
  /nix/store/vz9q2yngfnzrwzsnsq9m30k1c1nqrwf4-icu4c-73.2-dev
  /nix/store/1hrxvmasj9bsd0vd1pbp9hl31rh4flaw-iptables-1.8.9
  /nix/store/36p280pv1rv1a1zq997bjdrg9l5l9444-iso-codes-4.15.0
  /nix/store/jxksa9lnz3nv459frzp3pqnaxx1nh7kw-json-c-0.16
  /nix/store/pqgpr997150234a99v7zhilrd8wl8w0b-json-glib-1.6.6
  /nix/store/nwkjj3vaaiv7gy835wmjnx244md90sgb-libGL-1.6.0
  /nix/store/i4ia3nbmh52mzrcfv4j21kwq9pmfhcql-libGL-1.6.0-dev
  /nix/store/k9v7rqld577d521fja8wfdq39r8plnsz-libICE-1.1.1
  /nix/store/4qd9pg5flknb6yza0wr2vnkrw6fnxxxb-libICE-1.1.1-dev
  /nix/store/0qi9h7r991hfydh1584401da2mzl6jm0-libSM-1.2.4
  /nix/store/ad674n5hs9xxqgh2gq5zhwflkr1nnw86-libSM-1.2.4-dev
  /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6
  /nix/store/q326z33nbsiqcfyx3r32a2lh57m91vl2-libX11-1.8.6-dev
  /nix/store/rx23c9bzsysz63pdw6zcvcwg4iaga986-libXScrnSaver-1.2.4
  /nix/store/y03kj0yh1p8dlw2fk05dq8ksjnv35wly-libXau-1.0.11
  /nix/store/lja6drnnwkws14mbsywg4cld33vdqfpf-libXau-1.0.11-dev
  /nix/store/ajaj7rfd4pjsjr045rd5d2lq1pz3683v-libXcomposite-0.4.6
  /nix/store/rgmcaqzhg5rqyqxygk0v5h11rdimmdn2-libXcomposite-0.4.6-dev
  /nix/store/p8kckfh04k083ylbas604g3nhdlbxq1z-libXcursor-1.2.1
  /nix/store/n7fg8g2fzz8hpcmc10z4nvz0r9ng1inj-libXcursor-1.2.1-dev
  /nix/store/v9sznb6ikzlv8mwwx0q2n4zb9rv7dk1l-libXdamage-1.1.6
  /nix/store/j4j5dr7drxsf1zq8j77ydgnd6b0ipdkl-libXdamage-1.1.6-dev
  /nix/store/pilkni313ds2nzv6pc6ifi8m3s7rkg7x-libXdmcp-1.1.4
  /nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5
  /nix/store/dk5ykqlzxvy4zn7zbcyykkkjz92ll2qd-libXext-1.3.5-dev
  /nix/store/70jz0la256zc7vim1q9p7gs26rvi601g-libXfixes-6.0.1
  /nix/store/h2zmamn9hf71sqd6gn7x3fiizav04s0w-libXfixes-6.0.1-dev
  /nix/store/lv0c78rn9c3imdbif7bvzfq6p0bqwi21-libXft-2.3.8
  /nix/store/40r2j9i4fp5cjg306lckbgf34zk3hb8l-libXft-2.3.8-dev
  /nix/store/21qsjzqjwjyfmbh5gy1b9g5dmhy35w1f-libXi-1.8.1
  /nix/store/7zw24vgj64jkrw0xqps5wi6zpw7w0jdy-libXi-1.8.1-dev
  /nix/store/9p46zfnwkvl1zi8ghrs5qj5i839f9rwy-libXinerama-1.1.5
  /nix/store/h828mh818s45q7vrpp9sn446i4ava1a7-libXinerama-1.1.5-dev
  /nix/store/18har2a1sc7bh1fzd616is2byvdrgk58-libXrandr-1.5.3
  /nix/store/bg8857abrklp7xp3i62yvzy3wsygcv7m-libXrandr-1.5.3-dev
  /nix/store/9vj3dzx2cq80c9v51c8080mayq8y83mh-libXrender-0.9.11
  /nix/store/8rp6v6265q494cja41vc9anm79fsxaks-libXrender-0.9.11-dev
  /nix/store/r9z8h9dqmk4j62pwx7r0fygcbnk4qlqg-libXtst-1.2.4
  /nix/store/x227dszn2vnpm7rdpi0w81v2zjmb2pmb-libXxf86vm-1.1.5
  /nix/store/d1mgklnyy7pkasr6di9mpyaiymz6xjhg-libXxf86vm-1.1.5-dev
  /nix/store/j6yvs1q9lsshiwhgq3g4abwm7c5pq1gd-libapparmor-3.1.6
  /nix/store/vgivlw1g3ndiiv160ilajcrizrwzzv87-libargon2-20190702
  /nix/store/4hi5ypfqzbmvjz3m6za8hspvzwd7zsjn-libassuan-2.5.6
  /nix/store/1qh77c75bllww1v0n9kfzn7cgd9833pj-libbpf-1.2.2
  /nix/store/d53vjb00nwy59wycgcdpi2a91g8w6lz3-libcap-2.69
  /nix/store/0amaw20c4b1hxj44nmnpv1q5xxx644ad-libcap-2.69-dev
  /nix/store/3pwg030grrknc151mamzgn45cp0hx5a1-libcap-ng-0.8.3
  /nix/store/ska7h7plz9xkig5s1l59jmlmnr36i7m9-libcbor-unstable-2023-01-29
  /nix/store/kyl7p46llvz9arc4732rr24wbwd8snij-libdaemon-0.14
  /nix/store/b05p3r9l0x4fbwh57qv06cxgq24604k0-libdatrie-2019-12-20-lib
  /nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0
  /nix/store/x3316w897l06h7ds8mb4xbqjd4bksc3n-libdeflate-1.18
  /nix/store/yf8xc8a9a9xbqkx3ygd17sq1flb2k6cc-libdrm-2.4.115
  /nix/store/fvfq6gjg4q2jkz32pa0dnck1rzzlsimr-libdrm-2.4.115-bin
  /nix/store/fbv6i2v18vxklq6g5rpfh5d3ja0aizy2-libdrm-2.4.115-dev
  /nix/store/w7aqy4v5sx93s3gk01hfsv4iwagpzq4s-libelf-0.8.13
  /nix/store/dgzf7fkgpmmqk2qs07mz5hb3cxbq2mjh-libepoxy-1.5.10
  /nix/store/0jhjw06iipmnz6nm8r94zzvqsvlfs5w9-libevent-2.1.12
  /nix/store/gzwal5pljpd78bqrvy04i3r9ydb5zqf3-libffi-3.4.4-dev
  /nix/store/f5xmwnaim57695zyh1rmv10wjp0h16p2-libfido2-1.13.0
  /nix/store/qqq73sq0vyvrzqgdd2vvmnxl40l2b6fi-libgcrypt-1.10.2
  /nix/store/as57ja6jw950q57lk3l24dx5zgvys5vx-libglvnd-1.6.0
  /nix/store/r6nkslvrkvbmzb6rj148mi9s16wpq22i-libglvnd-1.6.0-dev
  /nix/store/6pfmrp789c8x6fwiiqnixyh6i1q1gd62-libgpg-error-1.47
  /nix/store/dqk8d4gz99xwjnbkm5zdmrm6x6md9wkc-libgpg-error-1.47-dev
  /nix/store/dw932dvfv8vaa617g2kdg3hwnh5sr92y-libjpeg-turbo-2.1.5.1
  /nix/store/53d1gx3hsf5aabq6spiqdxnq7646kr0y-libjpeg-turbo-2.1.5.1-bin
  /nix/store/qf706fbqdgj2n7cwdbr0nyibf3h16if8-libjpeg-turbo-2.1.5.1-dev
  /nix/store/8minx5h53cpradsr66z8295zdz8y1i9h-libkrb5-1.20.1
  /nix/store/bafpjfas8vshqfyxp4rf9b5kpjcj9k73-libkrb5-1.20.1-dev
  /nix/store/h9bjwhv47s1zpl1gij269zpda65cpf1l-libmicrohttpd-0.9.71
  /nix/store/18c36dcl8hhwaf79izrarw89n7gqr4lw-libmnl-1.0.5
  /nix/store/hz00dab547ny9m1z4ryb2jm3447hci82-libnetfilter_conntrack-1.0.9
  /nix/store/7va19r92k2p6d0sq0qnvnikqrwlh50m8-libnfnetlink-1.0.2
  /nix/store/q52w7qz97hjyw14swcs6fll1r89bav7h-libnftnl-1.2.6
  /nix/store/c7nbl568ki44yai3j3zb9mxxm2gg095z-libnl-3.7.0
  /nix/store/wyasrvlyj8ygp7n2flda6ajczkhgbffa-libnotify-0.8.2
  /nix/store/sb0dw7qkzj6mqc7icabcdfwm7lvv3m14-libnotify-0.8.2-dev
  /nix/store/2g5gpxcd0znv8gj5lxbm99n38imf8cgv-libpaper-1.1.28
  /nix/store/b3wdn9yijsw65y6rwqgh9wn5cb72b5sz-libpcap-1.10.4
  /nix/store/6q8bh4ig65054kfln57z5zdh8bnkrdkw-libpciaccess-0.17
  /nix/store/pzrr4vw5cx2p8229vw71fffq7kixfdf5-libpng-apng-1.6.39
  /nix/store/hzisryd7sp2c4876vbny9lh2plahyzry-libpng-apng-1.6.39-dev
  /nix/store/db2zfwmfjdppi77h5biv6f0q9pgxfzif-libpsl-0.21.2
  /nix/store/g8z1kbzd0p9bbscs18k5qyc6r0rv6akh-librsvg-2.56.3
  /nix/store/xpg42h70kqi4210668n9x641q6kk878v-librsvg-2.56.3-dev
  /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5
  /nix/store/0b22rb2nvgwnmklbpxr8sggf6j3vgc5s-libsecret-0.20.5-dev
  /nix/store/lpg2kfi54w421sg8ky7vz6ni8rzwiigb-libselinux-3.3
  /nix/store/knv3la8wvmvifcfsvf7qa012ydw2l439-libsoup-2.74.3
  /nix/store/3cmhgilizgvyz1r5di91wiwl33k9ac9j-libsoup-3.4.2
  /nix/store/ww40pffhs2019ysq5g6252dfzvvslini-libssh2-1.11.0
  /nix/store/cnah1y24vm6mdmwnplksmsifmqr38rj8-libssh2-1.11.0-dev
  /nix/store/7g8cyxwalrncay14rx3b3milbsln7vd1-libtasn1-4.19.0
  /nix/store/hvx95p0cq3mr5zd6wx4izbhva64j4rf8-libthai-0.1.29
  /nix/store/18cx0dv1alh3p4fm62pyp1pzlkra0z42-libtiff-4.5.1
  /nix/store/zh7gwxjjymzqw6672xvxaf8xi631kgqa-libtiff-4.5.1-bin
  /nix/store/yhq45k4p8g1l3fq8fjwsz06i225mlmf7-libtiff-4.5.1-dev
  /nix/store/g0ffqxqwpk5dgjnca16d55v473axb1cx-libusb-1.0.26
  /nix/store/6qm8yjccyfk4caxsiq8hgw2wc70p72x5-libuv-1.46.0
  /nix/store/fgd5ky5fnln2vaqip89m2ygsmmi47fqq-libuv-1.46.0-dev
  /nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15
  /nix/store/9vz2ablhz9flnkba7xi8magj06nqrq0f-libxcb-1.15-dev
  /nix/store/ipc7l2dwwwl2cqfjhc5k410bwb2drgcm-libxkbcommon-1.5.0
  /nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2
  /nix/store/0mwqz8r5iial1f9ji8pgx5cjyfb7zqvk-libxkbfile-1.1.2-dev
  /nix/store/91k2i1xd22xajm8y4bqc60dvbp59svv9-libxshmfence-1.3.2
  /nix/store/v1ivqpba2jbhm7cj50nnj2zy8n7f05vj-libxshmfence-1.3.2-dev
  /nix/store/ny5rqva39sy2bqkgmvq8djhy2wd8hmbr-linux-pam-1.5.2
  /nix/store/j5nj1yh6b0sgqi9cb21jcr83qnvi9sys-lvm2-2.03.22-lib
  /nix/store/nnz571mk87a3fjbdr7zrrsi866iphx0b-make-shell-wrapper-hook
  /nix/store/8k35d0k0sc4mhhmmyknfzz4rzcphjhrz-mesa-23.1.5
  /nix/store/7wrqyyqi7k8afqgv46c5jcb465hmiqw6-mesa-23.1.5-dev
  /nix/store/42pjwljwh1163xbszm5s1nfxjzc7jxqb-mirrors-list
  /nix/store/gsb6wnh4iqj9cl9n1jdg1w3ph2nmwg09-nettle-3.9.1
  /nix/store/px30hg6hhfnn41yl51xijalvl7y36c74-nghttp2-1.54.0
  /nix/store/a3qxxgfciwav132g6aphwgjsw3lxi3ln-nghttp2-1.54.0-dev
  /nix/store/hxzawm9v8cz5zj595wcwi1nvzxhfqmbc-nghttp2-1.54.0-lib
  /nix/store/kznkcghd53g88sg4xskd2m65fj0l0ql6-nodejs-18.17.1
  /nix/store/4dlp1q8qy779w8bjfcxw4qmvl3kvkx7w-npth-1.6
  /nix/store/z94ifzrv96p2m9fpjmylllcva1y3r8rz-nspr-4.35
  /nix/store/r2hr7ydpylb8v453w0gqdz3mvmkd6jp0-nspr-4.35-dev
  /nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90
  /nix/store/lpbqrckg0lnjf44y6m05f6khhhlnisxf-nss-3.90-dev
  /nix/store/l0a1z2d5hmyb6y4rdyyayl0afxjl8kwz-openssl-3.0.10
  /nix/store/v1mkq563a1frskgjcws0byw5w330f2xn-openssl-3.0.10-bin
  /nix/store/xhd3r9jg2cdkjg2xkl2hxbgrac2b5bf4-openssl-3.0.10-dev
  /nix/store/6782lsv710y3i1j0akckf2sh6yklpvjl-p11-kit-0.25.0
  /nix/store/yr9vkflhl34250qv7v3d3c8702857mpm-pango-1.50.14
  /nix/store/h7y4ilgyzzrfrp99c7dcn3db75kpv2nr-pango-1.50.14-bin
  /nix/store/00wcdbwxxpaxa50wcigjii3nd4h0q5ph-pango-1.50.14-dev
  /nix/store/13lky39i5y7yh3dafjf788l04k5lv5a3-pcre-8.45
  /nix/store/251l0zk73sfsias4qfnf1xcd7qcrd00r-pcsclite-1.9.5
  /nix/store/x1czqd7hrrx7brwv5sgp244d86jwiy48-pixman-0.42.2
  /nix/store/s2fik099wsc90c416h1p8nykjj4hibz0-publicsuffix-list-unstable-2023-02-16
  /nix/store/1qqybzk2xvv9nif8r1k75zr66m5d7ak2-python3-3.10.12-env
  /nix/store/72kfb9mf1mh9gh03880a7drmdlm1f4sy-python3.10-pyelftools-0.29
  /nix/store/186qlgzvfgj6ashzxiap4q99jqarwjks-ripgrep-13.0.0
  /nix/store/js1npcwdwcgcw42152r9fsgza94nzb3z-shadow-4.13
  /nix/store/k5nb8315akbxyqpgwqsqh8hdz1afggyd-shared-mime-info-2.2
  /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6
  /nix/store/73yb6q1rzm0fgi1iak0115rvnchjl07i-systemd-253.6-dev
  /nix/store/p2cg5fxl3iyc6kw8ac0nx0qlgsmpvaw9-tcb-1.2
  /nix/store/7p0bi40ay1gfgdaf6r6wbbn0h3p73kjb-tpm2-tss-4.0.1
  /nix/store/5if236sw6zi9pb0yv7q7l8smwvw771nq-tracker-3.5.3
  /nix/store/2bibqz0hdxj12h20r26n79czb05p1cjg-unbound-1.17.1-lib
  /nix/store/qhyisiwsifbxyqm7j7i3v66yrm952n0q-unzip-6.0
  /nix/store/xj49xs9db7ihh6q17cw5sjyilgn1734v-util-linux-minimal-2.39.1
  /nix/store/2yw0aaj3zn9l3mbqm3n2lhwycx3f4394-util-linux-minimal-2.39.1-bin
  /nix/store/1szdzq798q347bnn38rrdkhqnm90z95f-util-linux-minimal-2.39.1-dev
  /nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0
  /nix/store/ais2d1klfgzw232y02ajzl2kfyfj0nln-wayland-1.22.0-bin
  /nix/store/jg74fkb8rgkybs18zryzdcsqwp901kgj-wayland-1.22.0-dev
  /nix/store/vyl7v39s7yss08zvaylhi01q8dcgx9zd-wayland-protocols-1.32
  /nix/store/i94zilxs5hzmrv7dn9zyg9givbv2akcj-wrap-gapps-hook
  /nix/store/c2nkm5zsvz0khhlj47prgm6shg55mi6i-xcb-util-0.4.1
  /nix/store/r3v7w3mpvwjqggyjkia17j77dppzpbw4-xcb-util-0.4.1-dev
  /nix/store/rghlzvxcv2jrmv5pm94ql2c1as66fmk0-xkeyboard-config-2.39
  /nix/store/s93gkfvkk1d5h79inll2mbs9z1wy5p2l-xorgproto-2023.2
  /nix/store/a42x4i6ygz0679ka62j1gb6g2gxa6wx6-xz-5.4.4-dev
copying path '/nix/store/bkp6kqv0yy0zqfxrnd467mwc2g96kdn2-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/q67xa2v6b30q9lqvj577fml5bzpp6vpr-gsettings-desktop-schemas-44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s93gkfvkk1d5h79inll2mbs9z1wy5p2l-xorgproto-2023.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xj49xs9db7ihh6q17cw5sjyilgn1734v-util-linux-minimal-2.39.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vyl7v39s7yss08zvaylhi01q8dcgx9zd-wayland-protocols-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/7i8akvhiyjfs8v6kj8298drxffynx56k-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l9hwh1j724z9hagdqcg3gkd8myms5zqf-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/zb8w1ic4inxgxchlnwvwxg9vkbx08xz6-dns-root-data-2019-01-11' from 'https://cache.nixos.org'...
copying path '/nix/store/xvhhciclxnwsld0989079iwz1i003lmc-expat-2.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/36p280pv1rv1a1zq997bjdrg9l5l9444-iso-codes-4.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/186qlgzvfgj6ashzxiap4q99jqarwjks-ripgrep-13.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qhyisiwsifbxyqm7j7i3v66yrm952n0q-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/66hlvqib21rfgklm3gjxyhwzbprxvjhp-alsa-ucm-conf-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/vqi5agyn2zxn8j67r763camqqnnpv3kl-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pf39x2qbcv6ii8dd5i3dd34pqfnfkmja-audit-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nlyr2zqm7qfrx931wgqpsmcgi8hj0wan-attr-2.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2k111sb2cjzq9phi6la5kw7z7sc1gbrg-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/87mp44lcwgm035f1b5zc9nwyyxs77pxm-curl-8.2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/s39n4kcc48ks8jixgsk2izi9h7lrxgqa-elfutils-0.189' from 'https://cache.nixos.org'...
copying path '/nix/store/vydzy74yybdsxydxzjp11kwd9ajf25ll-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/7l2ljrlaz2isza2z32l8lr5gqdclqj52-fribidi-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/is9aph6vgc3npbir2d01ql5nx5hvbgpi-glibc-iconv-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/1qq748gdkykzykkxmi1kgpajnv27r92r-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/imhyvbpd6a4h849nmddsl8fphdxnhkc6-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/kir66dxqcpx2y317f9r48b08d84djp7q-hwdata-0.373' from 'https://cache.nixos.org'...
copying path '/nix/store/r4a8waqi90mmwafz86cj012h81smng3d-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/zswmb1194y2qi67afq992jcj4rpqcdqg-icu4c-73.2' from 'https://cache.nixos.org'...
copying path '/nix/store/igf8jn1lmd39wrzlpn83r23nga0jr1bh-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/agig39clzgzf9bgc9x6bs8dwjz38bqjk-fontconfig-2.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/y03kj0yh1p8dlw2fk05dq8ksjnv35wly-libXau-1.0.11' from 'https://cache.nixos.org'...
copying path '/nix/store/jxksa9lnz3nv459frzp3pqnaxx1nh7kw-json-c-0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/k9v7rqld577d521fja8wfdq39r8plnsz-libICE-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7kir90rk6clsih6fix7231lfsfy033i1-alsa-lib-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/pilkni313ds2nzv6pc6ifi8m3s7rkg7x-libXdmcp-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xb8cp4fdy7yk1s3s3xa3nahmwimq71gb-fribidi-1.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j6yvs1q9lsshiwhgq3g4abwm7c5pq1gd-libapparmor-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vgivlw1g3ndiiv160ilajcrizrwzzv87-libargon2-20190702' from 'https://cache.nixos.org'...
copying path '/nix/store/1qh77c75bllww1v0n9kfzn7cgd9833pj-libbpf-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/d53vjb00nwy59wycgcdpi2a91g8w6lz3-libcap-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/dqsip0hxvadgdwaplix8zwi77hqbxqpl-graphite2-1.3.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sq2hi9s92j4jdfpfbplyxhy2ba3sb9jk-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lja6drnnwkws14mbsywg4cld33vdqfpf-libXau-1.0.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4qd9pg5flknb6yza0wr2vnkrw6fnxxxb-libICE-1.1.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3pwg030grrknc151mamzgn45cp0hx5a1-libcap-ng-0.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/0qi9h7r991hfydh1584401da2mzl6jm0-libSM-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ska7h7plz9xkig5s1l59jmlmnr36i7m9-libcbor-unstable-2023-01-29' from 'https://cache.nixos.org'...
copying path '/nix/store/b05p3r9l0x4fbwh57qv06cxgq24604k0-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/kyl7p46llvz9arc4732rr24wbwd8snij-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/x3316w897l06h7ds8mb4xbqjd4bksc3n-libdeflate-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/w7aqy4v5sx93s3gk01hfsv4iwagpzq4s-libelf-0.8.13' from 'https://cache.nixos.org'...
copying path '/nix/store/0jhjw06iipmnz6nm8r94zzvqsvlfs5w9-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/4d6al51zzbnshshgf4f6jy9mi03q93ah-alsa-lib-1.2.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gzwal5pljpd78bqrvy04i3r9ydb5zqf3-libffi-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6pfmrp789c8x6fwiiqnixyh6i1q1gd62-libgpg-error-1.47' from 'https://cache.nixos.org'...
copying path '/nix/store/dw932dvfv8vaa617g2kdg3hwnh5sr92y-libjpeg-turbo-2.1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0amaw20c4b1hxj44nmnpv1q5xxx644ad-libcap-2.69-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ad674n5hs9xxqgh2gq5zhwflkr1nnw86-libSM-1.2.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/18c36dcl8hhwaf79izrarw89n7gqr4lw-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/8minx5h53cpradsr66z8295zdz8y1i9h-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pzrr4vw5cx2p8229vw71fffq7kixfdf5-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/hvx95p0cq3mr5zd6wx4izbhva64j4rf8-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/7g8cyxwalrncay14rx3b3milbsln7vd1-libtasn1-4.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6q8bh4ig65054kfln57z5zdh8bnkrdkw-libpciaccess-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/2g5gpxcd0znv8gj5lxbm99n38imf8cgv-libpaper-1.1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/g0ffqxqwpk5dgjnca16d55v473axb1cx-libusb-1.0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/6qm8yjccyfk4caxsiq8hgw2wc70p72x5-libuv-1.46.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c7nbl568ki44yai3j3zb9mxxm2gg095z-libnl-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7va19r92k2p6d0sq0qnvnikqrwlh50m8-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/91k2i1xd22xajm8y4bqc60dvbp59svv9-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ny5rqva39sy2bqkgmvq8djhy2wd8hmbr-linux-pam-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/q52w7qz97hjyw14swcs6fll1r89bav7h-libnftnl-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/yf8xc8a9a9xbqkx3ygd17sq1flb2k6cc-libdrm-2.4.115' from 'https://cache.nixos.org'...
copying path '/nix/store/nnz571mk87a3fjbdr7zrrsi866iphx0b-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/j5nj1yh6b0sgqi9cb21jcr83qnvi9sys-lvm2-2.03.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/fgd5ky5fnln2vaqip89m2ygsmmi47fqq-libuv-1.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/42pjwljwh1163xbszm5s1nfxjzc7jxqb-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/4c998w5xzfsllg9ql512d79awgch7prj-freetype-2.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hz00dab547ny9m1z4ryb2jm3447hci82-libnetfilter_conntrack-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/hzisryd7sp2c4876vbny9lh2plahyzry-libpng-apng-1.6.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qqq73sq0vyvrzqgdd2vvmnxl40l2b6fi-libgcrypt-1.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gsb6wnh4iqj9cl9n1jdg1w3ph2nmwg09-nettle-3.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v1ivqpba2jbhm7cj50nnj2zy8n7f05vj-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4hi5ypfqzbmvjz3m6za8hspvzwd7zsjn-libassuan-2.5.6' from 'https://cache.nixos.org'...
copying path '/nix/store/dqk8d4gz99xwjnbkm5zdmrm6x6md9wkc-libgpg-error-1.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/53d1gx3hsf5aabq6spiqdxnq7646kr0y-libjpeg-turbo-2.1.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/18cx0dv1alh3p4fm62pyp1pzlkra0z42-libtiff-4.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/px30hg6hhfnn41yl51xijalvl7y36c74-nghttp2-1.54.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hxzawm9v8cz5zj595wcwi1nvzxhfqmbc-nghttp2-1.54.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4dlp1q8qy779w8bjfcxw4qmvl3kvkx7w-npth-1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/fvfq6gjg4q2jkz32pa0dnck1rzzlsimr-libdrm-2.4.115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mwfa6k7pfj1qjcjjn8s4x7ckx884b4ac-cryptsetup-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/z94ifzrv96p2m9fpjmylllcva1y3r8rz-nspr-4.35' from 'https://cache.nixos.org'...
copying path '/nix/store/l0a1z2d5hmyb6y4rdyyayl0afxjl8kwz-openssl-3.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/6782lsv710y3i1j0akckf2sh6yklpvjl-p11-kit-0.25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qf706fbqdgj2n7cwdbr0nyibf3h16if8-libjpeg-turbo-2.1.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/13lky39i5y7yh3dafjf788l04k5lv5a3-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/9vz2ablhz9flnkba7xi8magj06nqrq0f-libxcb-1.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zh7gwxjjymzqw6672xvxaf8xi631kgqa-libtiff-4.5.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fbv6i2v18vxklq6g5rpfh5d3ja0aizy2-libdrm-2.4.115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a3qxxgfciwav132g6aphwgjsw3lxi3ln-nghttp2-1.54.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b3wdn9yijsw65y6rwqgh9wn5cb72b5sz-libpcap-1.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/8k35d0k0sc4mhhmmyknfzz4rzcphjhrz-mesa-23.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/r2hr7ydpylb8v453w0gqdz3mvmkd6jp0-nspr-4.35-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/251l0zk73sfsias4qfnf1xcd7qcrd00r-pcsclite-1.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bafpjfas8vshqfyxp4rf9b5kpjcj9k73-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x1czqd7hrrx7brwv5sgp244d86jwiy48-pixman-0.42.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lpg2kfi54w421sg8ky7vz6ni8rzwiigb-libselinux-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/7p0bi40ay1gfgdaf6r6wbbn0h3p73kjb-tpm2-tss-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lbihgbn4b189fqr4clwy3is7fxqywmrw-freetype-2.13.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/p2cg5fxl3iyc6kw8ac0nx0qlgsmpvaw9-tcb-1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/72kfb9mf1mh9gh03880a7drmdlm1f4sy-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/2bibqz0hdxj12h20r26n79czb05p1cjg-unbound-1.17.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/s2fik099wsc90c416h1p8nykjj4hibz0-publicsuffix-list-unstable-2023-02-16' from 'https://cache.nixos.org'...
copying path '/nix/store/vz9q2yngfnzrwzsnsq9m30k1c1nqrwf4-icu4c-73.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7532iq3clbwp4qd7nqdayc9bsb0hfd9j-gnupg-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/f5xmwnaim57695zyh1rmv10wjp0h16p2-libfido2-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1hrxvmasj9bsd0vd1pbp9hl31rh4flaw-iptables-1.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/db2zfwmfjdppi77h5biv6f0q9pgxfzif-libpsl-0.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ais2d1klfgzw232y02ajzl2kfyfj0nln-wayland-1.22.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/js1npcwdwcgcw42152r9fsgza94nzb3z-shadow-4.13' from 'https://cache.nixos.org'...
copying path '/nix/store/c2nkm5zsvz0khhlj47prgm6shg55mi6i-xcb-util-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zxqk02lzmvgx1ggrbx2c0nvzjv73mi2k-fontconfig-2.14.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rghlzvxcv2jrmv5pm94ql2c1as66fmk0-xkeyboard-config-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/jg74fkb8rgkybs18zryzdcsqwp901kgj-wayland-1.22.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r3v7w3mpvwjqggyjkia17j77dppzpbw4-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fpiv0rrq050sqmaqm0jpryjn1zfi4aga-fontconfig-2.14.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a42x4i6ygz0679ka62j1gb6g2gxa6wx6-xz-5.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0c7pj47zzhlgklm4v8jlykkiq3a92lm0-gnutls-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90' from 'https://cache.nixos.org'...
copying path '/nix/store/1qqybzk2xvv9nif8r1k75zr66m5d7ak2-python3-3.10.12-env' from 'https://cache.nixos.org'...
copying path '/nix/store/yhq45k4p8g1l3fq8fjwsz06i225mlmf7-libtiff-4.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ajaj7rfd4pjsjr045rd5d2lq1pz3683v-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/q326z33nbsiqcfyx3r32a2lh57m91vl2-libX11-1.8.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n3gqczwmv85566q3xq19w5i1y3p9935x-dbus-1.14.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/70jz0la256zc7vim1q9p7gs26rvi601g-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/9vj3dzx2cq80c9v51c8080mayq8y83mh-libXrender-0.9.11' from 'https://cache.nixos.org'...
copying path '/nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2yw0aaj3zn9l3mbqm3n2lhwycx3f4394-util-linux-minimal-2.39.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ipc7l2dwwwl2cqfjhc5k410bwb2drgcm-libxkbcommon-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kznkcghd53g88sg4xskd2m65fj0l0ql6-nodejs-18.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ww40pffhs2019ysq5g6252dfzvvslini-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v1mkq563a1frskgjcws0byw5w330f2xn-openssl-3.0.10-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p8kckfh04k083ylbas604g3nhdlbxq1z-libXcursor-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9p46zfnwkvl1zi8ghrs5qj5i839f9rwy-libXinerama-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/v9sznb6ikzlv8mwwx0q2n4zb9rv7dk1l-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/21qsjzqjwjyfmbh5gy1b9g5dmhy35w1f-libXi-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rx23c9bzsysz63pdw6zcvcwg4iaga986-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lv0c78rn9c3imdbif7bvzfq6p0bqwi21-libXft-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/dk5ykqlzxvy4zn7zbcyykkkjz92ll2qd-libXext-1.3.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/854jgmh4dla7i0d33h901d6vhwd1p4xs-auto-patchelf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/h2zmamn9hf71sqd6gn7x3fiizav04s0w-libXfixes-6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2g5287nbipd9xr1mqjp1m9pmg292nhal-dbus-1.14.8' from 'https://cache.nixos.org'...
copying path '/nix/store/18har2a1sc7bh1fzd616is2byvdrgk58-libXrandr-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8rp6v6265q494cja41vc9anm79fsxaks-libXrender-0.9.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x227dszn2vnpm7rdpi0w81v2zjmb2pmb-libXxf86vm-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/0ggch89pma24khn58igamvhmbvdqn4iw-curl-8.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6828n61l9rnhss1ykp7hz5vnwmgpnany-gdk-pixbuf-2.42.10' from 'https://cache.nixos.org'...
copying path '/nix/store/47xwfmvr5dbh0jkidallgfzhmhr3jwkv-desktop-file-utils-0.26' from 'https://cache.nixos.org'...
copying path '/nix/store/mnd23b8pb12mkc4fzvh3pdh23b5blxij-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/qacmq3399l9ncy3fjlp0kl6sir1wk0ih-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4z85925nggvjiqj8p8vkib5wrzs5r1pp-glib-2.76.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/pqgpr997150234a99v7zhilrd8wl8w0b-json-glib-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/n7fg8g2fzz8hpcmc10z4nvz0r9ng1inj-libXcursor-1.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rb0nbjxrj32k7gcbsqihwq1gq6qlv1li-harfbuzz-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h828mh818s45q7vrpp9sn446i4ava1a7-libXinerama-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r9z8h9dqmk4j62pwx7r0fygcbnk4qlqg-libXtst-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/rgmcaqzhg5rqyqxygk0v5h11rdimmdn2-libXcomposite-0.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j4j5dr7drxsf1zq8j77ydgnd6b0ipdkl-libXdamage-1.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/40r2j9i4fp5cjg306lckbgf34zk3hb8l-libXft-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h3m24d406gpfgnr2v2hkip46x721rir7-dbus-1.14.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/as57ja6jw950q57lk3l24dx5zgvys5vx-libglvnd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3cmhgilizgvyz1r5di91wiwl33k9ac9j-libsoup-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5' from 'https://cache.nixos.org'...
copying path '/nix/store/d1mgklnyy7pkasr6di9mpyaiymz6xjhg-libXxf86vm-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bg8857abrklp7xp3i62yvzy3wsygcv7m-libXrandr-1.5.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7zw24vgj64jkrw0xqps5wi6zpw7w0jdy-libXi-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/knv3la8wvmvifcfsvf7qa012ydw2l439-libsoup-2.74.3' from 'https://cache.nixos.org'...
copying path '/nix/store/0mwqz8r5iial1f9ji8pgx5cjyfb7zqvk-libxkbfile-1.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h9bjwhv47s1zpl1gij269zpda65cpf1l-libmicrohttpd-0.9.71' from 'https://cache.nixos.org'...
building '/nix/store/5q1aprr537rnjfabiy6l9xyz06qj3idx-code-url-handler.desktop.drv'...
building '/nix/store/s1ncb4s1qrkgkbjxzrg4a067n5x0dcgq-code.desktop.drv'...
copying path '/nix/store/k5nb8315akbxyqpgwqsqh8hdz1afggyd-shared-mime-info-2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1szdzq798q347bnn38rrdkhqnm90z95f-util-linux-minimal-2.39.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7wrqyyqi7k8afqgv46c5jcb465hmiqw6-mesa-23.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9i7hx6igi4wqqyyr046jlg2wwnv79rni-glib-2.76.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xhd3r9jg2cdkjg2xkl2hxbgrac2b5bf4-openssl-3.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lpbqrckg0lnjf44y6m05f6khhhlnisxf-nss-3.90-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6' from 'https://cache.nixos.org'...
copying path '/nix/store/sm03c1l9sjbkn674lsa8v66b2iv6bk6z-curl-8.2.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4a60431549mzjgcf9k3rh93zq3f19cpc-cups-2.4.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ws6zg7f1xnz5cxfs03f9y3fflcm5wvm8-harfbuzz-7.3.0-dev' from 'https://cache.nixos.org'...
/nix/store/jkff6900axsmr6yrcc3kwp3c9alw6vad-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/yk7zqqmsi885m9ha7il2pfjqmkmpd1xn-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/nwkjj3vaaiv7gy835wmjnx244md90sgb-libGL-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xzj3caxycdqz6ghpj5mi99pnzm7d4if0-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r6nkslvrkvbmzb6rj148mi9s16wpq22i-libglvnd-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wyasrvlyj8ygp7n2flda6ajczkhgbffa-libnotify-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cnah1y24vm6mdmwnplksmsifmqr38rj8-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1904ljw3dyipyhd6zylarhyqjnvxmyid-gdk-pixbuf-2.42.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0b22rb2nvgwnmklbpxr8sggf6j3vgc5s-libsecret-0.20.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/64dq8b702ncczkffv7biv34vwax5j61f-electron-asar-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/dgzf7fkgpmmqk2qs07mz5hb3cxbq2mjh-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/sb0dw7qkzj6mqc7icabcdfwm7lvv3m14-libnotify-0.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i4ia3nbmh52mzrcfv4j21kwq9pmfhcql-libGL-1.6.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ah2slqhlnzvv92wa87i08msm9d7dv8zx-cups-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/yr9vkflhl34250qv7v3d3c8702857mpm-pango-1.50.14' from 'https://cache.nixos.org'...
copying path '/nix/store/5dg50lpz358zl6f3jya9jx7mqiihggyd-gobject-introspection-1.76.1' from 'https://cache.nixos.org'...
copying path '/nix/store/73yb6q1rzm0fgi1iak0115rvnchjl07i-systemd-253.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3' from 'https://cache.nixos.org'...
copying path '/nix/store/gvsf6nc81hlli9s8mnk0mkgz1awav9d3-curl-8.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1ri6xlkmhy9m4xsz8ys9bq4js6jjkh86-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g8z1kbzd0p9bbscs18k5qyc6r0rv6akh-librsvg-2.56.3' from 'https://cache.nixos.org'...
copying path '/nix/store/h7y4ilgyzzrfrp99c7dcn3db75kpv2nr-pango-1.50.14-bin' from 'https://cache.nixos.org'...
building '/nix/store/nnpc09hr4iyydz0xidjp1vpfmjfi8jzd-VSCode_1.82.1_linux-x64.tar.gz.drv'...
copying path '/nix/store/5if236sw6zi9pb0yv7q7l8smwvw771nq-tracker-3.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cz76d5si1cb7h2yp4pslglgrj48sn1jf-at-spi2-core-2.48.3-dev' from 'https://cache.nixos.org'...

trying https://update.code.visualstudio.com/1.82.1/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/00wcdbwxxpaxa50wcigjii3nd4h0q5ph-pango-1.50.14-dev' from 'https://cache.nixos.org'...
100   134  100   134    0     0   1015      0 --:--:-- --:--:-- --:--:--  1015
copying path '/nix/store/3awj0g759zfkgxcvnrydhna6s5aif3zw-cups-2.4.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/90v3wqw9rc0m9kj2kd322dq9ijkpn1cv-gtk+3-3.24.38' from 'https://cache.nixos.org'...
copying path '/nix/store/xpg42h70kqi4210668n9x641q6kk878v-librsvg-2.56.3-dev' from 'https://cache.nixos.org'...
100  129M  100  129M    0     0   125M      0  0:00:01  0:00:01 --:--:--  125M
copying path '/nix/store/h6363ljhqxayzxcnix6l74km99kwf8j4-gtk+3-3.24.38-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/i94zilxs5hzmrv7dn9zyg9givbv2akcj-wrap-gapps-hook' from 'https://cache.nixos.org'...
building '/nix/store/dyp82qa5gz36j2dv0666wp0wmbifwmcs-vscode-1.82.1.drv'...
unpacking sources
unpacking source archive /nix/store/d25xlq882z2grlicjvkjmqqxcdi3jddp-VSCode_1.82.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1694162507 of file VSCode-linux-x64/resources/app/node_modules.asar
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
Wrapping program '/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/bin/code-tunnel
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/chrome_crashpad_handler
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libGLESv2.so
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libvulkan.so.1
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/code
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libffmpeg.so
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libEGL.so
shrinking /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/chrome-sandbox
checking for references to /build/ in /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1...
patching script interpreter paths in /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/bin/.code-wrapped: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/bin/code: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/bash"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/out/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/bash"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/git/dist/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/git/dist/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/git/dist/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/sh"
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/targets/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/m36d29gn5gm9bk0g7fcln1v8171hvn95-bash-5.2-p15/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/qhyisiwsifbxyqm7j7i3v66yrm952n0q-unzip-6.0/lib'),
          PosixPath('/nix/store/854jgmh4dla7i0d33h901d6vhwd1p4xs-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/r4a8waqi90mmwafz86cj012h81smng3d-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/64dq8b702ncczkffv7biv34vwax5j61f-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/i94zilxs5hzmrv7dn9zyg9givbv2akcj-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/nnz571mk87a3fjbdr7zrrsi866iphx0b-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/l9hwh1j724z9hagdqcg3gkd8myms5zqf-die-hook/lib'),
          PosixPath('/nix/store/h6363ljhqxayzxcnix6l74km99kwf8j4-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/cz76d5si1cb7h2yp4pslglgrj48sn1jf-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/h3m24d406gpfgnr2v2hkip46x721rir7-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/xvhhciclxnwsld0989079iwz1i003lmc-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/3dmavjv0mj5h014i90bj9gsa9vddhnjb-expat-2.5.0/lib'),
          PosixPath('/nix/store/n3gqczwmv85566q3xq19w5i1y3p9935x-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/2g5287nbipd9xr1mqjp1m9pmg292nhal-dbus-1.14.8/lib'),
          PosixPath('/nix/store/9i7hx6igi4wqqyyr046jlg2wwnv79rni-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/wv9bahc4cgf1bvp5g6jx0l5vi123kgl0-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib'),
          PosixPath('/nix/store/gzwal5pljpd78bqrvy04i3r9ydb5zqf3-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/df10ppbxbsc5xnyc1bsh4xra2vxq5dbb-libffi-3.4.4/lib'),
          PosixPath('/nix/store/v3364hpcrck5yviwi97brxba1s3nadn4-gettext-0.21.1/lib'),
          PosixPath('/nix/store/is9aph6vgc3npbir2d01ql5nx5hvbgpi-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/4z85925nggvjiqj8p8vkib5wrzs5r1pp-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib'),
          PosixPath('/nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/1ri6xlkmhy9m4xsz8ys9bq4js6jjkh86-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/fpiv0rrq050sqmaqm0jpryjn1zfi4aga-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/lbihgbn4b189fqr4clwy3is7fxqywmrw-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/vqi5agyn2zxn8j67r763camqqnnpv3kl-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/7284vinlwkp93151h6r3jcmdp5463rq9-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/afnipzq5w9ggwb4pn7s17id8hfd87hwi-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/wfkj1yz7if1acpz6xcj6h06bl0wzk13n-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/gzwwz0j5k2q0qn3bdphay75ahv9iiw5j-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/mrd7c014k8sji7d5ll0yiaxk529731p8-brotli-1.0.9/lib'),
          PosixPath('/nix/store/hzisryd7sp2c4876vbny9lh2plahyzry-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/pzrr4vw5cx2p8229vw71fffq7kixfdf5-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/4c998w5xzfsllg9ql512d79awgch7prj-freetype-2.13.1/lib'),
          PosixPath('/nix/store/zxqk02lzmvgx1ggrbx2c0nvzjv73mi2k-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/x1czqd7hrrx7brwv5sgp244d86jwiy48-pixman-0.42.2/lib'),
          PosixPath('/nix/store/dk5ykqlzxvy4zn7zbcyykkkjz92ll2qd-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/s93gkfvkk1d5h79inll2mbs9z1wy5p2l-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/lja6drnnwkws14mbsywg4cld33vdqfpf-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/y03kj0yh1p8dlw2fk05dq8ksjnv35wly-libXau-1.0.11/lib'),
          PosixPath('/nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5/lib'),
          PosixPath('/nix/store/8rp6v6265q494cja41vc9anm79fsxaks-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/q326z33nbsiqcfyx3r32a2lh57m91vl2-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/9vz2ablhz9flnkba7xi8magj06nqrq0f-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15/lib'),
          PosixPath('/nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib'),
          PosixPath('/nix/store/9vj3dzx2cq80c9v51c8080mayq8y83mh-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/r3v7w3mpvwjqggyjkia17j77dppzpbw4-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/c2nkm5zsvz0khhlj47prgm6shg55mi6i-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/i4ia3nbmh52mzrcfv4j21kwq9pmfhcql-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/nwkjj3vaaiv7gy835wmjnx244md90sgb-libGL-1.6.0/lib'),
          PosixPath('/nix/store/as57ja6jw950q57lk3l24dx5zgvys5vx-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/r6nkslvrkvbmzb6rj148mi9s16wpq22i-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/xzj3caxycdqz6ghpj5mi99pnzm7d4if0-cairo-1.16.0/lib'),
          PosixPath('/nix/store/xb8cp4fdy7yk1s3s3xa3nahmwimq71gb-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/7l2ljrlaz2isza2z32l8lr5gqdclqj52-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/1904ljw3dyipyhd6zylarhyqjnvxmyid-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/yhq45k4p8g1l3fq8fjwsz06i225mlmf7-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/x3316w897l06h7ds8mb4xbqjd4bksc3n-libdeflate-1.18/lib'),
          PosixPath('/nix/store/qf706fbqdgj2n7cwdbr0nyibf3h16if8-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/53d1gx3hsf5aabq6spiqdxnq7646kr0y-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/dw932dvfv8vaa617g2kdg3hwnh5sr92y-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/a42x4i6ygz0679ka62j1gb6g2gxa6wx6-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/xm6vmd1fq87mh70b793xzs39wnc084sw-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/76xssy04mbjrjvccfkn43d4x0x2xp5ic-xz-5.4.4/lib'),
          PosixPath('/nix/store/zh7gwxjjymzqw6672xvxaf8xi631kgqa-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/18cx0dv1alh3p4fm62pyp1pzlkra0z42-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/6828n61l9rnhss1ykp7hz5vnwmgpnany-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/q67xa2v6b30q9lqvj577fml5bzpp6vpr-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/4qd9pg5flknb6yza0wr2vnkrw6fnxxxb-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/k9v7rqld577d521fja8wfdq39r8plnsz-libICE-1.1.1/lib'),
          PosixPath('/nix/store/ad674n5hs9xxqgh2gq5zhwflkr1nnw86-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/0qi9h7r991hfydh1584401da2mzl6jm0-libSM-1.2.4/lib'),
          PosixPath('/nix/store/rgmcaqzhg5rqyqxygk0v5h11rdimmdn2-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/h2zmamn9hf71sqd6gn7x3fiizav04s0w-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/70jz0la256zc7vim1q9p7gs26rvi601g-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/ajaj7rfd4pjsjr045rd5d2lq1pz3683v-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/n7fg8g2fzz8hpcmc10z4nvz0r9ng1inj-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/p8kckfh04k083ylbas604g3nhdlbxq1z-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/j4j5dr7drxsf1zq8j77ydgnd6b0ipdkl-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/v9sznb6ikzlv8mwwx0q2n4zb9rv7dk1l-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/7zw24vgj64jkrw0xqps5wi6zpw7w0jdy-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/21qsjzqjwjyfmbh5gy1b9g5dmhy35w1f-libXi-1.8.1/lib'),
          PosixPath('/nix/store/bg8857abrklp7xp3i62yvzy3wsygcv7m-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/18har2a1sc7bh1fzd616is2byvdrgk58-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/00wcdbwxxpaxa50wcigjii3nd4h0q5ph-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/ws6zg7f1xnz5cxfs03f9y3fflcm5wvm8-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/dqsip0hxvadgdwaplix8zwi77hqbxqpl-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/imhyvbpd6a4h849nmddsl8fphdxnhkc6-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/rb0nbjxrj32k7gcbsqihwq1gq6qlv1li-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/40r2j9i4fp5cjg306lckbgf34zk3hb8l-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/lv0c78rn9c3imdbif7bvzfq6p0bqwi21-libXft-2.3.8/lib'),
          PosixPath('/nix/store/h7y4ilgyzzrfrp99c7dcn3db75kpv2nr-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/yr9vkflhl34250qv7v3d3c8702857mpm-pango-1.50.14/lib'),
          PosixPath('/nix/store/jg74fkb8rgkybs18zryzdcsqwp901kgj-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/ais2d1klfgzw232y02ajzl2kfyfj0nln-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib'),
          PosixPath('/nix/store/vyl7v39s7yss08zvaylhi01q8dcgx9zd-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/h828mh818s45q7vrpp9sn446i4ava1a7-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/9p46zfnwkvl1zi8ghrs5qj5i839f9rwy-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/3awj0g759zfkgxcvnrydhna6s5aif3zw-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/sq2hi9s92j4jdfpfbplyxhy2ba3sb9jk-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/1qq748gdkykzykkxmi1kgpajnv27r92r-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/4a60431549mzjgcf9k3rh93zq3f19cpc-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/ah2slqhlnzvv92wa87i08msm9d7dv8zx-cups-2.4.6/lib'),
          PosixPath('/nix/store/90v3wqw9rc0m9kj2kd322dq9ijkpn1cv-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/xpg42h70kqi4210668n9x641q6kk878v-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/g8z1kbzd0p9bbscs18k5qyc6r0rv6akh-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/c6aivy3h5kgibrxnciq4l60hraygp07y-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/18scd1x0r0b0xk9g9xqjgcsd0y4j75xb-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/bxsly8a56yb8kyrq03s82a3vyc8fqrb3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/9n7n6vy7aqncbsdzr3w6bw3bq1a6xm7k-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/sgdq3c3lp6qabfwnrq26qzvrxx101hgi-strip.sh/lib'),
          PosixPath('/nix/store/v1wa8ysdv5lc516fbh25m8ysigwv1k20-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/yrjm2yaqy70jacs7mzkvmrg23iyjwm9q-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/qacmq3399l9ncy3fjlp0kl6sir1wk0ih-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/0b22rb2nvgwnmklbpxr8sggf6j3vgc5s-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/rx23c9bzsysz63pdw6zcvcwg4iaga986-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/v1ivqpba2jbhm7cj50nnj2zy8n7f05vj-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/91k2i1xd22xajm8y4bqc60dvbp59svv9-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/8ihllqw53ndm2ylvibyl1h0kbxdabdkw-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/4khaz9q96z5nkgvh3150pz2ijhah30pr-gcc-12.3.0/lib'),
          PosixPath('/nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/dqk8d4gz99xwjnbkm5zdmrm6x6md9wkc-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/6pfmrp789c8x6fwiiqnixyh6i1q1gd62-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/4d6al51zzbnshshgf4f6jy9mi03q93ah-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/7kir90rk6clsih6fix7231lfsfy033i1-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/r2hr7ydpylb8v453w0gqdz3mvmkd6jp0-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/z94ifzrv96p2m9fpjmylllcva1y3r8rz-nspr-4.35/lib'),
          PosixPath('/nix/store/lpbqrckg0lnjf44y6m05f6khhhlnisxf-nss-3.90-dev/lib'),
          PosixPath('/nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90/lib'),
          PosixPath('/nix/store/r9z8h9dqmk4j62pwx7r0fygcbnk4qlqg-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/0mwqz8r5iial1f9ji8pgx5cjyfb7zqvk-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/0amaw20c4b1hxj44nmnpv1q5xxx644ad-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/igf8jn1lmd39wrzlpn83r23nga0jr1bh-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/nlyr2zqm7qfrx931wgqpsmcgi8hj0wan-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/iy98w96czin7yn1m4g01bv8dy8rn14f4-attr-2.5.1/lib'),
          PosixPath('/nix/store/7spv90rkbaf394hh1fzx0p8a1xzx3jhs-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/d53vjb00nwy59wycgcdpi2a91g8w6lz3-libcap-2.69/lib'),
          PosixPath('/nix/store/73yb6q1rzm0fgi1iak0115rvnchjl07i-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib'),
          PosixPath('/nix/store/sb0dw7qkzj6mqc7icabcdfwm7lvv3m14-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/wyasrvlyj8ygp7n2flda6ajczkhgbffa-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/1szdzq798q347bnn38rrdkhqnm90z95f-util-linux-minimal-2.39.1-dev/lib'),
          PosixPath('/nix/store/2yw0aaj3zn9l3mbqm3n2lhwycx3f4394-util-linux-minimal-2.39.1-bin/lib'),
          PosixPath('/nix/store/b686rq3liv9m60ck3r2rg8klk6bkarr5-util-linux-minimal-2.39.1-lib/lib'),
          PosixPath('/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/fbv6i2v18vxklq6g5rpfh5d3ja0aizy2-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/fvfq6gjg4q2jkz32pa0dnck1rzzlsimr-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/yf8xc8a9a9xbqkx3ygd17sq1flb2k6cc-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/7wrqyyqi7k8afqgv46c5jcb465hmiqw6-mesa-23.1.5-dev/lib'),
          PosixPath('/nix/store/d1mgklnyy7pkasr6di9mpyaiymz6xjhg-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/x227dszn2vnpm7rdpi0w81v2zjmb2pmb-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/8k35d0k0sc4mhhmmyknfzz4rzcphjhrz-mesa-23.1.5/lib'),
          PosixPath('/nix/store/qhyisiwsifbxyqm7j7i3v66yrm952n0q-unzip-6.0/lib'),
          PosixPath('/nix/store/854jgmh4dla7i0d33h901d6vhwd1p4xs-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/r4a8waqi90mmwafz86cj012h81smng3d-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/64dq8b702ncczkffv7biv34vwax5j61f-electron-asar-3.2.4/lib'),
          PosixPath('/nix/store/i94zilxs5hzmrv7dn9zyg9givbv2akcj-wrap-gapps-hook/lib'),
          PosixPath('/nix/store/nnz571mk87a3fjbdr7zrrsi866iphx0b-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/l9hwh1j724z9hagdqcg3gkd8myms5zqf-die-hook/lib'),
          PosixPath('/nix/store/h6363ljhqxayzxcnix6l74km99kwf8j4-gtk+3-3.24.38-dev/lib'),
          PosixPath('/nix/store/cz76d5si1cb7h2yp4pslglgrj48sn1jf-at-spi2-core-2.48.3-dev/lib'),
          PosixPath('/nix/store/h3m24d406gpfgnr2v2hkip46x721rir7-dbus-1.14.8-dev/lib'),
          PosixPath('/nix/store/xvhhciclxnwsld0989079iwz1i003lmc-expat-2.5.0-dev/lib'),
          PosixPath('/nix/store/3dmavjv0mj5h014i90bj9gsa9vddhnjb-expat-2.5.0/lib'),
          PosixPath('/nix/store/n3gqczwmv85566q3xq19w5i1y3p9935x-dbus-1.14.8-lib/lib'),
          PosixPath('/nix/store/2g5287nbipd9xr1mqjp1m9pmg292nhal-dbus-1.14.8/lib'),
          PosixPath('/nix/store/9i7hx6igi4wqqyyr046jlg2wwnv79rni-glib-2.76.4-dev/lib'),
          PosixPath('/nix/store/wv9bahc4cgf1bvp5g6jx0l5vi123kgl0-zlib-1.2.13-dev/lib'),
          PosixPath('/nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib'),
          PosixPath('/nix/store/gzwal5pljpd78bqrvy04i3r9ydb5zqf3-libffi-3.4.4-dev/lib'),
          PosixPath('/nix/store/df10ppbxbsc5xnyc1bsh4xra2vxq5dbb-libffi-3.4.4/lib'),
          PosixPath('/nix/store/v3364hpcrck5yviwi97brxba1s3nadn4-gettext-0.21.1/lib'),
          PosixPath('/nix/store/is9aph6vgc3npbir2d01ql5nx5hvbgpi-glibc-iconv-2.37/lib'),
          PosixPath('/nix/store/4z85925nggvjiqj8p8vkib5wrzs5r1pp-glib-2.76.4-bin/lib'),
          PosixPath('/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib'),
          PosixPath('/nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3/lib'),
          PosixPath('/nix/store/1ri6xlkmhy9m4xsz8ys9bq4js6jjkh86-cairo-1.16.0-dev/lib'),
          PosixPath('/nix/store/fpiv0rrq050sqmaqm0jpryjn1zfi4aga-fontconfig-2.14.2-dev/lib'),
          PosixPath('/nix/store/lbihgbn4b189fqr4clwy3is7fxqywmrw-freetype-2.13.1-dev/lib'),
          PosixPath('/nix/store/vqi5agyn2zxn8j67r763camqqnnpv3kl-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/7284vinlwkp93151h6r3jcmdp5463rq9-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/afnipzq5w9ggwb4pn7s17id8hfd87hwi-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/wfkj1yz7if1acpz6xcj6h06bl0wzk13n-brotli-1.0.9-dev/lib'),
          PosixPath('/nix/store/gzwwz0j5k2q0qn3bdphay75ahv9iiw5j-brotli-1.0.9-lib/lib'),
          PosixPath('/nix/store/mrd7c014k8sji7d5ll0yiaxk529731p8-brotli-1.0.9/lib'),
          PosixPath('/nix/store/hzisryd7sp2c4876vbny9lh2plahyzry-libpng-apng-1.6.39-dev/lib'),
          PosixPath('/nix/store/pzrr4vw5cx2p8229vw71fffq7kixfdf5-libpng-apng-1.6.39/lib'),
          PosixPath('/nix/store/4c998w5xzfsllg9ql512d79awgch7prj-freetype-2.13.1/lib'),
          PosixPath('/nix/store/zxqk02lzmvgx1ggrbx2c0nvzjv73mi2k-fontconfig-2.14.2-bin/lib'),
          PosixPath('/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib'),
          PosixPath('/nix/store/x1czqd7hrrx7brwv5sgp244d86jwiy48-pixman-0.42.2/lib'),
          PosixPath('/nix/store/dk5ykqlzxvy4zn7zbcyykkkjz92ll2qd-libXext-1.3.5-dev/lib'),
          PosixPath('/nix/store/s93gkfvkk1d5h79inll2mbs9z1wy5p2l-xorgproto-2023.2/lib'),
          PosixPath('/nix/store/lja6drnnwkws14mbsywg4cld33vdqfpf-libXau-1.0.11-dev/lib'),
          PosixPath('/nix/store/y03kj0yh1p8dlw2fk05dq8ksjnv35wly-libXau-1.0.11/lib'),
          PosixPath('/nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5/lib'),
          PosixPath('/nix/store/8rp6v6265q494cja41vc9anm79fsxaks-libXrender-0.9.11-dev/lib'),
          PosixPath('/nix/store/q326z33nbsiqcfyx3r32a2lh57m91vl2-libX11-1.8.6-dev/lib'),
          PosixPath('/nix/store/9vz2ablhz9flnkba7xi8magj06nqrq0f-libxcb-1.15-dev/lib'),
          PosixPath('/nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15/lib'),
          PosixPath('/nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib'),
          PosixPath('/nix/store/9vj3dzx2cq80c9v51c8080mayq8y83mh-libXrender-0.9.11/lib'),
          PosixPath('/nix/store/r3v7w3mpvwjqggyjkia17j77dppzpbw4-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/c2nkm5zsvz0khhlj47prgm6shg55mi6i-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/i4ia3nbmh52mzrcfv4j21kwq9pmfhcql-libGL-1.6.0-dev/lib'),
          PosixPath('/nix/store/nwkjj3vaaiv7gy835wmjnx244md90sgb-libGL-1.6.0/lib'),
          PosixPath('/nix/store/as57ja6jw950q57lk3l24dx5zgvys5vx-libglvnd-1.6.0/lib'),
          PosixPath('/nix/store/r6nkslvrkvbmzb6rj148mi9s16wpq22i-libglvnd-1.6.0-dev/lib'),
          PosixPath('/nix/store/xzj3caxycdqz6ghpj5mi99pnzm7d4if0-cairo-1.16.0/lib'),
          PosixPath('/nix/store/xb8cp4fdy7yk1s3s3xa3nahmwimq71gb-fribidi-1.0.13-dev/lib'),
          PosixPath('/nix/store/7l2ljrlaz2isza2z32l8lr5gqdclqj52-fribidi-1.0.13/lib'),
          PosixPath('/nix/store/1904ljw3dyipyhd6zylarhyqjnvxmyid-gdk-pixbuf-2.42.10-dev/lib'),
          PosixPath('/nix/store/yhq45k4p8g1l3fq8fjwsz06i225mlmf7-libtiff-4.5.1-dev/lib'),
          PosixPath('/nix/store/x3316w897l06h7ds8mb4xbqjd4bksc3n-libdeflate-1.18/lib'),
          PosixPath('/nix/store/qf706fbqdgj2n7cwdbr0nyibf3h16if8-libjpeg-turbo-2.1.5.1-dev/lib'),
          PosixPath('/nix/store/53d1gx3hsf5aabq6spiqdxnq7646kr0y-libjpeg-turbo-2.1.5.1-bin/lib'),
          PosixPath('/nix/store/dw932dvfv8vaa617g2kdg3hwnh5sr92y-libjpeg-turbo-2.1.5.1/lib'),
          PosixPath('/nix/store/a42x4i6ygz0679ka62j1gb6g2gxa6wx6-xz-5.4.4-dev/lib'),
          PosixPath('/nix/store/xm6vmd1fq87mh70b793xzs39wnc084sw-xz-5.4.4-bin/lib'),
          PosixPath('/nix/store/76xssy04mbjrjvccfkn43d4x0x2xp5ic-xz-5.4.4/lib'),
          PosixPath('/nix/store/zh7gwxjjymzqw6672xvxaf8xi631kgqa-libtiff-4.5.1-bin/lib'),
          PosixPath('/nix/store/18cx0dv1alh3p4fm62pyp1pzlkra0z42-libtiff-4.5.1/lib'),
          PosixPath('/nix/store/6828n61l9rnhss1ykp7hz5vnwmgpnany-gdk-pixbuf-2.42.10/lib'),
          PosixPath('/nix/store/q67xa2v6b30q9lqvj577fml5bzpp6vpr-gsettings-desktop-schemas-44.0/lib'),
          PosixPath('/nix/store/4qd9pg5flknb6yza0wr2vnkrw6fnxxxb-libICE-1.1.1-dev/lib'),
          PosixPath('/nix/store/k9v7rqld577d521fja8wfdq39r8plnsz-libICE-1.1.1/lib'),
          PosixPath('/nix/store/ad674n5hs9xxqgh2gq5zhwflkr1nnw86-libSM-1.2.4-dev/lib'),
          PosixPath('/nix/store/0qi9h7r991hfydh1584401da2mzl6jm0-libSM-1.2.4/lib'),
          PosixPath('/nix/store/rgmcaqzhg5rqyqxygk0v5h11rdimmdn2-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/h2zmamn9hf71sqd6gn7x3fiizav04s0w-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/70jz0la256zc7vim1q9p7gs26rvi601g-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/ajaj7rfd4pjsjr045rd5d2lq1pz3683v-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/n7fg8g2fzz8hpcmc10z4nvz0r9ng1inj-libXcursor-1.2.1-dev/lib'),
          PosixPath('/nix/store/p8kckfh04k083ylbas604g3nhdlbxq1z-libXcursor-1.2.1/lib'),
          PosixPath('/nix/store/j4j5dr7drxsf1zq8j77ydgnd6b0ipdkl-libXdamage-1.1.6-dev/lib'),
          PosixPath('/nix/store/v9sznb6ikzlv8mwwx0q2n4zb9rv7dk1l-libXdamage-1.1.6/lib'),
          PosixPath('/nix/store/7zw24vgj64jkrw0xqps5wi6zpw7w0jdy-libXi-1.8.1-dev/lib'),
          PosixPath('/nix/store/21qsjzqjwjyfmbh5gy1b9g5dmhy35w1f-libXi-1.8.1/lib'),
          PosixPath('/nix/store/bg8857abrklp7xp3i62yvzy3wsygcv7m-libXrandr-1.5.3-dev/lib'),
          PosixPath('/nix/store/18har2a1sc7bh1fzd616is2byvdrgk58-libXrandr-1.5.3/lib'),
          PosixPath('/nix/store/00wcdbwxxpaxa50wcigjii3nd4h0q5ph-pango-1.50.14-dev/lib'),
          PosixPath('/nix/store/ws6zg7f1xnz5cxfs03f9y3fflcm5wvm8-harfbuzz-7.3.0-dev/lib'),
          PosixPath('/nix/store/dqsip0hxvadgdwaplix8zwi77hqbxqpl-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/imhyvbpd6a4h849nmddsl8fphdxnhkc6-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/rb0nbjxrj32k7gcbsqihwq1gq6qlv1li-harfbuzz-7.3.0/lib'),
          PosixPath('/nix/store/40r2j9i4fp5cjg306lckbgf34zk3hb8l-libXft-2.3.8-dev/lib'),
          PosixPath('/nix/store/lv0c78rn9c3imdbif7bvzfq6p0bqwi21-libXft-2.3.8/lib'),
          PosixPath('/nix/store/h7y4ilgyzzrfrp99c7dcn3db75kpv2nr-pango-1.50.14-bin/lib'),
          PosixPath('/nix/store/yr9vkflhl34250qv7v3d3c8702857mpm-pango-1.50.14/lib'),
          PosixPath('/nix/store/jg74fkb8rgkybs18zryzdcsqwp901kgj-wayland-1.22.0-dev/lib'),
          PosixPath('/nix/store/ais2d1klfgzw232y02ajzl2kfyfj0nln-wayland-1.22.0-bin/lib'),
          PosixPath('/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib'),
          PosixPath('/nix/store/vyl7v39s7yss08zvaylhi01q8dcgx9zd-wayland-protocols-1.32/lib'),
          PosixPath('/nix/store/h828mh818s45q7vrpp9sn446i4ava1a7-libXinerama-1.1.5-dev/lib'),
          PosixPath('/nix/store/9p46zfnwkvl1zi8ghrs5qj5i839f9rwy-libXinerama-1.1.5/lib'),
          PosixPath('/nix/store/3awj0g759zfkgxcvnrydhna6s5aif3zw-cups-2.4.6-dev/lib'),
          PosixPath('/nix/store/sq2hi9s92j4jdfpfbplyxhy2ba3sb9jk-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/1qq748gdkykzykkxmi1kgpajnv27r92r-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/4a60431549mzjgcf9k3rh93zq3f19cpc-cups-2.4.6-lib/lib'),
          PosixPath('/nix/store/ah2slqhlnzvv92wa87i08msm9d7dv8zx-cups-2.4.6/lib'),
          PosixPath('/nix/store/90v3wqw9rc0m9kj2kd322dq9ijkpn1cv-gtk+3-3.24.38/lib'),
          PosixPath('/nix/store/xpg42h70kqi4210668n9x641q6kk878v-librsvg-2.56.3-dev/lib'),
          PosixPath('/nix/store/g8z1kbzd0p9bbscs18k5qyc6r0rv6akh-librsvg-2.56.3/lib'),
          PosixPath('/nix/store/c6aivy3h5kgibrxnciq4l60hraygp07y-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/18scd1x0r0b0xk9g9xqjgcsd0y4j75xb-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/bxsly8a56yb8kyrq03s82a3vyc8fqrb3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/9n7n6vy7aqncbsdzr3w6bw3bq1a6xm7k-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/sgdq3c3lp6qabfwnrq26qzvrxx101hgi-strip.sh/lib'),
          PosixPath('/nix/store/v1wa8ysdv5lc516fbh25m8ysigwv1k20-gcc-wrapper-12.3.0/lib'),
          PosixPath('/nix/store/yrjm2yaqy70jacs7mzkvmrg23iyjwm9q-binutils-wrapper-2.40/lib'),
          PosixPath('/nix/store/qacmq3399l9ncy3fjlp0kl6sir1wk0ih-dconf-0.40.0-lib/lib'),
          PosixPath('/nix/store/0b22rb2nvgwnmklbpxr8sggf6j3vgc5s-libsecret-0.20.5-dev/lib'),
          PosixPath('/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib'),
          PosixPath('/nix/store/rx23c9bzsysz63pdw6zcvcwg4iaga986-libXScrnSaver-1.2.4/lib'),
          PosixPath('/nix/store/v1ivqpba2jbhm7cj50nnj2zy8n7f05vj-libxshmfence-1.3.2-dev/lib'),
          PosixPath('/nix/store/91k2i1xd22xajm8y4bqc60dvbp59svv9-libxshmfence-1.3.2/lib'),
          PosixPath('/nix/store/8ihllqw53ndm2ylvibyl1h0kbxdabdkw-libkrb5-1.20.1-dev/lib'),
          PosixPath('/nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib'),
          PosixPath('/nix/store/4khaz9q96z5nkgvh3150pz2ijhah30pr-gcc-12.3.0/lib'),
          PosixPath('/nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib/lib'),
          PosixPath('/nix/store/dqk8d4gz99xwjnbkm5zdmrm6x6md9wkc-libgpg-error-1.47-dev/lib'),
          PosixPath('/nix/store/6pfmrp789c8x6fwiiqnixyh6i1q1gd62-libgpg-error-1.47/lib'),
          PosixPath('/nix/store/4d6al51zzbnshshgf4f6jy9mi03q93ah-alsa-lib-1.2.9-dev/lib'),
          PosixPath('/nix/store/7kir90rk6clsih6fix7231lfsfy033i1-alsa-lib-1.2.9/lib'),
          PosixPath('/nix/store/r2hr7ydpylb8v453w0gqdz3mvmkd6jp0-nspr-4.35-dev/lib'),
          PosixPath('/nix/store/z94ifzrv96p2m9fpjmylllcva1y3r8rz-nspr-4.35/lib'),
          PosixPath('/nix/store/lpbqrckg0lnjf44y6m05f6khhhlnisxf-nss-3.90-dev/lib'),
          PosixPath('/nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90/lib'),
          PosixPath('/nix/store/r9z8h9dqmk4j62pwx7r0fygcbnk4qlqg-libXtst-1.2.4/lib'),
          PosixPath('/nix/store/0mwqz8r5iial1f9ji8pgx5cjyfb7zqvk-libxkbfile-1.1.2-dev/lib'),
          PosixPath('/nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2/lib'),
          PosixPath('/nix/store/0amaw20c4b1hxj44nmnpv1q5xxx644ad-libcap-2.69-dev/lib'),
          PosixPath('/nix/store/igf8jn1lmd39wrzlpn83r23nga0jr1bh-attr-2.5.1-dev/lib'),
          PosixPath('/nix/store/nlyr2zqm7qfrx931wgqpsmcgi8hj0wan-attr-2.5.1-bin/lib'),
          PosixPath('/nix/store/iy98w96czin7yn1m4g01bv8dy8rn14f4-attr-2.5.1/lib'),
          PosixPath('/nix/store/7spv90rkbaf394hh1fzx0p8a1xzx3jhs-libcap-2.69-lib/lib'),
          PosixPath('/nix/store/d53vjb00nwy59wycgcdpi2a91g8w6lz3-libcap-2.69/lib'),
          PosixPath('/nix/store/73yb6q1rzm0fgi1iak0115rvnchjl07i-systemd-253.6-dev/lib'),
          PosixPath('/nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib'),
          PosixPath('/nix/store/sb0dw7qkzj6mqc7icabcdfwm7lvv3m14-libnotify-0.8.2-dev/lib'),
          PosixPath('/nix/store/wyasrvlyj8ygp7n2flda6ajczkhgbffa-libnotify-0.8.2/lib'),
          PosixPath('/nix/store/1szdzq798q347bnn38rrdkhqnm90z95f-util-linux-minimal-2.39.1-dev/lib'),
          PosixPath('/nix/store/2yw0aaj3zn9l3mbqm3n2lhwycx3f4394-util-linux-minimal-2.39.1-bin/lib'),
          PosixPath('/nix/store/b686rq3liv9m60ck3r2rg8klk6bkarr5-util-linux-minimal-2.39.1-lib/lib'),
          PosixPath('/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib'),
          PosixPath('/nix/store/fbv6i2v18vxklq6g5rpfh5d3ja0aizy2-libdrm-2.4.115-dev/lib'),
          PosixPath('/nix/store/fvfq6gjg4q2jkz32pa0dnck1rzzlsimr-libdrm-2.4.115-bin/lib'),
          PosixPath('/nix/store/yf8xc8a9a9xbqkx3ygd17sq1flb2k6cc-libdrm-2.4.115/lib'),
          PosixPath('/nix/store/7wrqyyqi7k8afqgv46c5jcb465hmiqw6-mesa-23.1.5-dev/lib'),
          PosixPath('/nix/store/d1mgklnyy7pkasr6di9mpyaiymz6xjhg-libXxf86vm-1.1.5-dev/lib'),
          PosixPath('/nix/store/x227dszn2vnpm7rdpi0w81v2zjmb2pmb-libXxf86vm-1.1.5/lib'),
          PosixPath('/nix/store/8k35d0k0sc4mhhmmyknfzz4rzcphjhrz-mesa-23.1.5/lib')],
 'paths': [PosixPath('/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1')],
 'recursive': True,
 'runtime_dependencies': [PosixPath('/nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib'),
                          PosixPath('/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib'),
                          PosixPath('/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib'),
                          PosixPath('/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib'),
                          PosixPath('/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib')]}
setting interpreter of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/chrome_crashpad_handler
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/chrome_crashpad_handler
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib:/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib:/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib:/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib:/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libvk_swiftshader.so
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libGLESv2.so
    libX11.so.6 -> found: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib
    libXext.so.6 -> found: /nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5/lib
    libxcb.so.1 -> found: /nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib:/nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5/lib:/nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libvulkan.so.1
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/code
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/code
    libffmpeg.so -> found: /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode
    libgobject-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgio-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libnss3.so -> found: /nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90/lib
    libnssutil3.so -> found: /nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90/lib
    libsmime3.so -> found: /nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90/lib
    libnspr4.so -> found: /nix/store/z94ifzrv96p2m9fpjmylllcva1y3r8rz-nspr-4.35/lib
    libatk-1.0.so.0 -> found: /nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3/lib
    libatk-bridge-2.0.so.0 -> found: /nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3/lib
    libdbus-1.so.3 -> found: /nix/store/n3gqczwmv85566q3xq19w5i1y3p9935x-dbus-1.14.8-lib/lib
    libdrm.so.2 -> found: /nix/store/yf8xc8a9a9xbqkx3ygd17sq1flb2k6cc-libdrm-2.4.115/lib
    libgtk-3.so.0 -> found: /nix/store/90v3wqw9rc0m9kj2kd322dq9ijkpn1cv-gtk+3-3.24.38/lib
    libpango-1.0.so.0 -> found: /nix/store/yr9vkflhl34250qv7v3d3c8702857mpm-pango-1.50.14/lib
    libcairo.so.2 -> found: /nix/store/xzj3caxycdqz6ghpj5mi99pnzm7d4if0-cairo-1.16.0/lib
    libX11.so.6 -> found: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib
    libXcomposite.so.1 -> found: /nix/store/ajaj7rfd4pjsjr045rd5d2lq1pz3683v-libXcomposite-0.4.6/lib
    libXdamage.so.1 -> found: /nix/store/v9sznb6ikzlv8mwwx0q2n4zb9rv7dk1l-libXdamage-1.1.6/lib
    libXext.so.6 -> found: /nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5/lib
    libXfixes.so.3 -> found: /nix/store/70jz0la256zc7vim1q9p7gs26rvi601g-libXfixes-6.0.1/lib
    libXrandr.so.2 -> found: /nix/store/18har2a1sc7bh1fzd616is2byvdrgk58-libXrandr-1.5.3/lib
    libgbm.so.1 -> found: /nix/store/8k35d0k0sc4mhhmmyknfzz4rzcphjhrz-mesa-23.1.5/lib
    libexpat.so.1 -> found: /nix/store/3dmavjv0mj5h014i90bj9gsa9vddhnjb-expat-2.5.0/lib
    libxcb.so.1 -> found: /nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15/lib
    libxkbcommon.so.0 -> found: /nix/store/ipc7l2dwwwl2cqfjhc5k410bwb2drgcm-libxkbcommon-1.5.0/lib
    libasound.so.2 -> found: /nix/store/7kir90rk6clsih6fix7231lfsfy033i1-alsa-lib-1.2.9/lib
    libatspi.so.0 -> found: /nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib:/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib:/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib:/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib:/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode:/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib:/nix/store/vqpg2hlqxkhsdfy20dskh97bsd800wb8-nss-3.90/lib:/nix/store/z94ifzrv96p2m9fpjmylllcva1y3r8rz-nspr-4.35/lib:/nix/store/1bi8v58yq39z30q1szpqawzx0p5lhzcl-at-spi2-core-2.48.3/lib:/nix/store/n3gqczwmv85566q3xq19w5i1y3p9935x-dbus-1.14.8-lib/lib:/nix/store/yf8xc8a9a9xbqkx3ygd17sq1flb2k6cc-libdrm-2.4.115/lib:/nix/store/90v3wqw9rc0m9kj2kd322dq9ijkpn1cv-gtk+3-3.24.38/lib:/nix/store/yr9vkflhl34250qv7v3d3c8702857mpm-pango-1.50.14/lib:/nix/store/xzj3caxycdqz6ghpj5mi99pnzm7d4if0-cairo-1.16.0/lib:/nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib:/nix/store/ajaj7rfd4pjsjr045rd5d2lq1pz3683v-libXcomposite-0.4.6/lib:/nix/store/v9sznb6ikzlv8mwwx0q2n4zb9rv7dk1l-libXdamage-1.1.6/lib:/nix/store/dxs75ddpkqb6kz0fjvbmznpsj7mwvc93-libXext-1.3.5/lib:/nix/store/70jz0la256zc7vim1q9p7gs26rvi601g-libXfixes-6.0.1/lib:/nix/store/18har2a1sc7bh1fzd616is2byvdrgk58-libXrandr-1.5.3/lib:/nix/store/8k35d0k0sc4mhhmmyknfzz4rzcphjhrz-mesa-23.1.5/lib:/nix/store/3dmavjv0mj5h014i90bj9gsa9vddhnjb-expat-2.5.0/lib:/nix/store/n93df5q2nkcfkg1gn8yc4x31dzrsamxs-libxcb-1.15/lib:/nix/store/ipc7l2dwwwl2cqfjhc5k410bwb2drgcm-libxkbcommon-1.5.0/lib:/nix/store/7kir90rk6clsih6fix7231lfsfy033i1-alsa-lib-1.2.9/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libffmpeg.so
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/libEGL.so
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/chrome-sandbox
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/chrome-sandbox
setting RPATH to: /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib:/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib:/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib:/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib:/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib
setting interpreter of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/bin/code-tunnel
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/bin/code-tunnel
    libz.so.1 -> found: /nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib:/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib:/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib:/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib:/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib:/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib:/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib:/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib:/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib:/nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib:/nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/native-watchdog/build/Release/watchdog.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/native-is-elevated/build/Release/iselevated.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting interpreter of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/node-vsce-sign/bin/vsce-sign
    libz.so.1 -> found: /nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib/lib
setting RPATH to: /nix/store/i0lc8fswlqfh59bf3480n5rgjhqnpdvr-systemd-253.6/lib:/nix/store/9a0px23rsi9ylxpvwi5qy3mkfvrxpbaq-fontconfig-2.14.2-lib/lib:/nix/store/58v2kwdl0jkyfybg9z04lij25g1k0ffq-libdbusmenu-glib-16.04.0/lib:/nix/store/3bp79vdcgvs02dqm1jz7v110jy9m3kyk-wayland-1.22.0/lib:/nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/m1rszkm1s0d5z12r3pyg1rp0rns5hdm9-zlib-1.2.13/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib:/nix/store/gi26p79iq8jrw51irq5x82c2cqlgicxi-gcc-12.3.0-lib/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/vsda/build/Release/vsda.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/kerberos.node
    libkrb5.so.3 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/kerberos/build/Release/obj.target/kerberos.node
    libkrb5.so.3 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgssapi_krb5.so.2 -> found: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/01qn4g83hjzqmd8yfbb3dz32dzp8zjvg-libkrb5-1.20.1/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/keytar/build/Release/keytar.node
    libsecret-1.so.0 -> found: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/keytar/build/Release/obj.target/keytar.node
    libsecret-1.so.0 -> found: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib
    libgio-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgobject-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libglib-2.0.so.0 -> found: /nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/3b4yzr08c4jxc6v5bf2d4rfbkdr6q5xw-libsecret-0.20.5/lib:/nix/store/xq4s68bfp0hbx68fc1dlvv43a8mv0a1k-glib-2.76.4/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@vscode/sqlite3/build/Release/vscode-sqlite3.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@vscode/spdlog/build/Release/spdlog.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/@vscode/policy-watcher/build/Release/vscode-policy-watcher.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/windows-foreground-love/build/Release/obj.target/foreground_love.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/native-keymap/build/Release/keymapping.node
    libX11.so.6 -> found: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib
    libxkbfile.so.1 -> found: /nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2/lib
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/pgdp4mwzyyhsyn41vh4kj68rvvsfp6nn-libX11-1.8.6/lib:/nix/store/ah160c0l4wc4shsmi7vwjkr4da6zk2za-libxkbfile-1.1.2/lib:/nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
searching for dependencies of /nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1/lib/vscode/resources/app/node_modules/node-pty/build/Release/pty.node
    libgcc_s.so.1 -> found: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
setting RPATH to: /nix/store/s2pgr9iqj60mfnmabixnqacxl4bzb408-gcc-12.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/261cys3yhwc49j69xb8ndr7w2ih9v6hz-vscode-1.82.1
```
