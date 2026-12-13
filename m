From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mate-applets, mate-common, mate-notification-daemon and 4 more: enable strictDeps
Date: Sun, 13 Dec 2026 22:30:13 +0000
Message-ID: <598335.c7681696786@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335#issuecomment-7681696786
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598335`
Commit: [`ba7f440d524fbaa314cbb6aa1b46ad8cb816d0a3`](https://github.com/NixOS/nixpkgs/commit/ba7f440d524fbaa314cbb6aa1b46ad8cb816d0a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba7f440d524fbaa314cbb6aa1b46ad8cb816d0a3..pull/598335/head))
Merge: [`56f3ae699a39852f67f9e46b8bff35ff62e38fe5`](https://github.com/NixOS/nixpkgs/commit/56f3ae699a39852f67f9e46b8bff35ff62e38fe5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49168258305/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vm2q4y3ri4hmfqlqg4h86wxg2wv4gpfr-mate-session-manager-1.28.2 \
  /nix/store/sxrc0fzindvi4193fxz12yfk7zq6xpvj-themechanger-0.12.1 \
  /nix/store/0c9hg481brfayf5pkv4p98j7xrazp9m7-pix-3.4.14 \
  /nix/store/1p4z44hx1q2kycaf8yp8mvfi55k26ix6-libmateweather-1.28.2 \
  /nix/store/pqgdjg39dc3hwac50hyx2g8jx5k6hq6h-timeshift-26.11.2-man \
  /nix/store/xizs8z8zwrb9xkvrs5hv9hkh5qfsxaxm-mate-panel-1.28.7 \
  /nix/store/fi61wg9jw15x3l7qcdpfigj6s8wkrcd0-python3.13-python-xapp-3.0.6 \
  /nix/store/p7jzs7d42ag1yhqjcn5dr7ys6gag24hb-cinnamon-session-6.8.0 \
  /nix/store/ji6r4rs15n7pny26wjhrnwp7c6nm3pdk-mate-panel-1.28.7-man \
  /nix/store/7qsrimil2ldzy4hyjaz9cyqnzvwvjlnd-mate-notification-daemon-1.28.5 \
  /nix/store/xvyc24b8n2pn0rqrs80mpcfqg3ywzzks-clockenstein-2.0.8 \
  /nix/store/hh39kqmf02z2yfdzk25b63jpr0052q8f-xapp-3.4.4 \
  /nix/store/li5r55zx3lvfaacxph1qrpykimwsjzlg-xfce4-settings-4.20.5 \
  /nix/store/p5831jv7yp203isvy8mia1mmd0zdiyda-mate-menus-1.28.1 \
  /nix/store/6pf26vb8pwv622kyczsb0c57p7mrx6f0-superlight-1.0.7 \
  /nix/store/y6z86f5byx10lrkzpydcld1yfid5s7l5-xed-editor-3.9.4 \
  /nix/store/z4p3r02bm8w8v9v69yg9ypid22zk7hvd-mate-power-manager-1.28.1-man \
  /nix/store/i6p9dklyknch49bhb7pp4b3x62kqzfa3-mate-netbook-1.26.0-man \
  /nix/store/rc2ilaa1wrmk8dllgf8n61c6wkyyamkw-mate-system-monitor-1.28.2 \
  /nix/store/crjgffpblhjrshm2m9x6dylsp8yb6z0i-nemo-6.8.6-man \
  /nix/store/ip9rr1jin11hn8sdfpwi59rsqmkhrr15-mate-sensors-applet-1.28.0 \
  /nix/store/2riipvldfr8w0r1l36hdirrszirpjl4g-mate-common-1.28.0 \
  /nix/store/gm1404ir37lzzxkbaf9964rm6b5h4b7n-mate-wayland-session-1.28.6 \
  /nix/store/0k4i4s3sl8w3dkfbbp2izd00dzn08qc3-mate-netbook-1.26.0 \
  /nix/store/q3971dqbq73ymggcr81h8319bi61iv51-mate-control-center-1.28.2 \
  /nix/store/pnf36dngi8s3fxpdpwhmnl0dq7j8yywn-sticky-1.35 \
  /nix/store/mvzs6gr49yyqmmhfz52dkj91vn1zfhf2-nemo-with-extensions-6.8.6 \
  /nix/store/dn2mqxff7yrd9disp38b256xlqg8y6rf-marco-1.28.2 \
  /nix/store/68h09z8zqirvgv0xq0ig6ig5rx9lybz7-bulky-4.5 \
  /nix/store/aknwjay520yjhcclj7v7w8pza0963hzy-timeshift-26.11.2 \
  /nix/store/karc4i9p9zyp4cz7lhk2z3xdqfmdzzsn-xepub-1.0.8 \
  /nix/store/ya35b5nf9cs4k8xf2l4afaxdm8kj5m5r-mate-settings-daemon-wrapped-1.28.0 \
  /nix/store/lxhjh0k9h4zmw6n4sc62184daa90gai2-mate-panel-with-applets-1.28.7 \
  /nix/store/3l9jc28v5x5nf6p80z8g010yspgjwrdh-xapp-thumbnailers-1.2.10 \
  /nix/store/9cxk48y61jp6c6rhlc13vhdxr3j10b2g-mate-terminal-1.28.3 \
  /nix/store/rmk3p5bw6qw340c4k03pwqqv7a2cr4yc-velocitty-1.1.2 \
  /nix/store/frklkbz2s62q44vqfqg6gj8ma2x1afgp-timeshift-26.11.2-man \
  /nix/store/knqzx2lx5nql4wijakwlrs059mfp8rpl-eom-1.28.1 \
  /nix/store/vw3qp7ssj50isg0n3c8mhqcpxdn9w4yl-nemo-python-6.8.2 \
  /nix/store/7pyl1r3ikmwdr5v5gf7jv5lkmn24rf38-xdg-desktop-portal-xapp-1.2.3 \
  /nix/store/kkmcxafcq0bxsa0hyc9c8i5i6mpkrh09-nemo-6.8.6 \
  /nix/store/57jnpx2qa5aysairjvyx0c3d066h66v1-mate-gsettings-overrides \
  /nix/store/ib2zg64vb2sjgmsrk8pfgpriwd5k82gp-mate-indicator-applet-1.28.1 \
  /nix/store/jmc18i1ypl39bp2wg9mpnga48dfsdrak-mate-screensaver-1.28.1 \
  /nix/store/svd5w004iw71p6x0vh1qk1qy9yxs2wmp-xreader-4.6.12 \
  /nix/store/ay00h9qm6pm0dq9nf168zch3ajsy6ng1-hypnotix-5.12 \
  /nix/store/nsryb8zra2hxfmvp4i5gggk9anbk0x80-cinnamon-screensaver-6.8.2 \
  /nix/store/chcp3b0fic6x5k0vcdf0ddzs1k89db1m-python3.14-python-xapp-3.0.6 \
  /nix/store/ccyskvxf0n1mfrxzcrn5cvfy3595fm77-nemo-preview-6.8.2 \
  /nix/store/8zlr4qv7ahqkaajn648rhk369pvd0cxr-mate-notification-daemon-1.28.5-man \
  /nix/store/jin42w69vjrjqiasqm7hlhnrx61amxfa-nemo-fileroller-6.8.2 \
  /nix/store/w8hqskm7jmj3yafv72ihbapwfzf94n2k-xapp-3.4.4-dev \
  /nix/store/bpmpsbj43zf46nwan8wrnnzflscxgdmy-mate-settings-daemon-wrapped-1.28.0-man \
  /nix/store/p70hhby4wn0mv0x1kzsiz2vy3dyblj20-cinnamon-gsettings-overrides \
  /nix/store/4ymg76qmxxn9gr4il954k69m79203hhr-ayatana-indicator-display-26.6.0 \
  /nix/store/64xc418y8cfqib50xjy712738a8zrm7a-timeshift-26.11.2 \
  /nix/store/235i39kkbviw7f2xxd6fgdc0sp0rx413-engrampa-1.28.7 \
  /nix/store/f6xwcp7x4sim6i33gp3wsqfrqfz6k1fz-warpinator-2.0.9 \
  /nix/store/n3zrxz1436l6nq8g9myacz15qqirh729-caja-with-extensions-1.28.0-man \
  /nix/store/1sd1mfrn7n7rbpaw6bj0l7ablzngyhxd-mate-applets-1.28.1-man \
  /nix/store/whw0km9y48vvp45f54mx0sym16kjir60-mate-utils-1.28.3 \
  /nix/store/cv3snfjh5r75sm6v6xg63xbi4n7y3rx8-unfold-1.0.7 \
  /nix/store/80gf0wyx072yiv06fvsbfrcj30b5gh8d-mate-media-1.28.2-man \
  /nix/store/zxdz2bxpi8519l9i63yn21k8ql194kdi-mate-tweak-22.10.0-dist \
  /nix/store/iys2y42gvj2xm44vi1a3dyf4ym6lxrny-mate-media-1.28.2 \
  /nix/store/z8jav0a2z3p3dv12jvdzzq2kb3c43n7d-mate-power-manager-1.28.1 \
  /nix/store/31xyyqjn12l3mqlxq8xzgb31zcsbb49r-xviewer-3.4.20 \
  /nix/store/gw28vigvibdp3h4gfpxw70qasqrgcy2z-mate-utils-1.28.3-man \
  /nix/store/9qd4v9gl249d7nb91p57wlrq9xd7hrm9-timeshift-26.11.2 \
  /nix/store/g81llvxzzn5s1djqmn2xxjfxzzkasmrl-mate-tweak-22.10.0 \
  /nix/store/7974d639laqiyc88bkl98mkgg88xj6zk-pluma-1.28.1 \
  /nix/store/hjhli2lwb2ncwxiw3r2b1w51xbllyjp5-mate-panel-with-applets-1.28.7-man \
  /nix/store/pm3j474kc08rrdsyndmdjqr1s69v4ql1-cinnamon-6.8.6 \
  /nix/store/3vdjzpk1pd7zxwjjb34zpjnp54jx0xxa-caja-with-extensions-1.28.0 \
  /nix/store/j7dgv8chc3d23ynz5v9n3h5jhpc9mx34-mate-applets-1.28.1 \
  /nix/store/spi4zgpa97ba8j90s08lrvad87nwy6gg-xmonad-log-applet-mate-2.1.0-unstable-2017-09-15 \
  /nix/store/4h9c105dvygnivxlw9vpx4ypy3gc8wm5-nemo-6.8.6-dev \
  /nix/store/3gb3d9v591l2n2rxcsy9k2hpz8nkz1w2-timeshift-26.11.2-man \
  /nix/store/61zx2l8vxprdk7mjdy204w98yzz0lbl2-mozo-1.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zcrlyr6ps9yqzkhlgj2zs5jawgk414z5-mozo-1.28.0 \
  /nix/store/9khvqk1f3a587drgjfbr0r0f2p8d2i8x-mate-terminal-1.28.3 \
  /nix/store/ssf1i9wcr74bprfdc2jirby1mfnc6mdi-mate-indicator-applet-1.28.1 \
  /nix/store/xxrkm8sk0w5524nqrc2hb0w8f5zs321m-python3.14-python-xapp-3.0.6 \
  /nix/store/nr5k0jvf5nnds79pbpp46v0x0lwprcyx-timeshift-26.11.2 \
  /nix/store/jj1y569acpsdrclcnyscs05cpw927yvz-warpinator-2.0.9 \
  /nix/store/wsqhp5vicplwaychd8myypfrw0gqkz58-cinnamon-gsettings-overrides \
  /nix/store/4hfcimzx0g52yf6a5p88z3hch4i01mz8-xed-editor-3.9.4 \
  /nix/store/nmm8fyvy9hrplh99l551mjb05m6vbyg1-mate-utils-1.28.3-man \
  /nix/store/l5bjinb6ham5v4d119xy5vr0cafh4ysi-mate-notification-daemon-1.28.5 \
  /nix/store/f6jdrd28i3j47sx2qafz29r0ma5nnpdw-timeshift-26.11.2-man \
  /nix/store/rji1hx7zjvrz1ga5dss6h7hkh37yzhmg-cinnamon-screensaver-6.8.2 \
  /nix/store/37h5pla73708vz4v14g9fihrjr8mj4da-mate-sensors-applet-1.28.0 \
  /nix/store/wyq80641zw9jfxmqxz1h4bnfh2n10jlm-xapp-3.4.4-dev \
  /nix/store/8a2zazbl4qw9wg87kplcfwjgg7fwvqxy-ayatana-indicator-display-26.6.0 \
  /nix/store/4rcrc1nma1zabknhmgy4qxr5xmrvyg19-clockenstein-2.0.8 \
  /nix/store/wrbkwaczrjl9lazcckvskacaqri0v08h-nemo-6.8.6-dev \
  /nix/store/ykslj73p7gm2mrl0cg2dbb704dbrf1a9-pix-3.4.14 \
  /nix/store/f98ax5v0qlv5wva4305p7fz4pvhwl0hw-mate-settings-daemon-wrapped-1.28.0 \
  /nix/store/kdvd5yazjrfb310dq5583qspsnsddwzv-mate-notification-daemon-1.28.5-man \
  /nix/store/1k73i3qa71zada5qcvz4d3g94pk3s861-sticky-1.35 \
  /nix/store/yfkja2xfjqqbl41br7xr91xjd0b7mnfl-xepub-1.0.8 \
  /nix/store/yhnz8cc27a4i3ap399aw29r351q85svg-themechanger-0.12.1 \
  /nix/store/af8l8k20mh2n6dww1c3747in5jrwb66x-nemo-with-extensions-6.8.6 \
  /nix/store/zy1h32zi9yhc4qnkvm4nri2s38bbyiny-mate-power-manager-1.28.1-man \
  /nix/store/lz0pgpxp7vljfn36dsl6dlalp08khlph-timeshift-26.11.2 \
  /nix/store/f65azf223nr3lql6c4wpj73ivh2v1f00-mate-system-monitor-1.28.2 \
  /nix/store/ffd53k1ni2sbsrirpjrs6qzyj7v520dr-timeshift-26.11.2-man \
  /nix/store/7j3nq4jmxdmkfwi14521kic7lj1885j1-mate-tweak-22.10.0-dist \
  /nix/store/bzmival6zrykrzvf81r67by674v62052-mate-panel-1.28.7-man \
  /nix/store/3jsh1j60p8v46r0ysg0wmyh9i5k3na22-caja-with-extensions-1.28.0 \
  /nix/store/4cfa5zxh1qy8waxhigxpv87i8s8qs5x0-bulky-4.5 \
  /nix/store/ybjm08y17gvz2z56nkgxq10mrp5m7xi4-mate-panel-1.28.7 \
  /nix/store/vbh2fkg63pm6jid5znqh721hjv68lcqa-caja-with-extensions-1.28.0-man \
  /nix/store/5jzwhmrka3723c8r1jwciwqgsjmii88n-mate-netbook-1.26.0 \
  /nix/store/cpvn8s8mlh6zvhjpg94j3j463ws13z9c-mate-menus-1.28.1 \
  /nix/store/yzjmc48sn6q1b573ywvwrd5j99ydsp5s-unfold-1.0.7 \
  /nix/store/hq6xisfvv2pajxip2945yc6xi3h394iv-mate-media-1.28.2-man \
  /nix/store/580fadbpc6dwypyw8sq9hzf7adzknab4-nemo-preview-6.8.2 \
  /nix/store/mzyhchkahk2jy5g6b6sn5rwhn4w8w0pp-mate-applets-1.28.1 \
  /nix/store/3zcfbpwx02aj3yfw5s9ll7wgc69g2jwk-mate-session-manager-1.28.2 \
  /nix/store/nr9gih17ry5c2milh610140jn4rshhda-mate-tweak-22.10.0 \
  /nix/store/q1bqsgmm8ly2ax97hlip0v8qxyyk9arc-xapp-thumbnailers-1.2.10 \
  /nix/store/3ggwv7y4yal58lxqn0zy85is59jj4537-mate-applets-1.28.1-man \
  /nix/store/k4bdfzhf2m53bkcgb6iplrkvp7h2ggkp-timeshift-26.11.2 \
  /nix/store/kv66j8gcrdp8vy1qdk89ghn5mnd6jy9k-nemo-fileroller-6.8.2 \
  /nix/store/h15a67khcxpcwiy3s70l3d7kp23d2hld-mate-wayland-session-1.28.6 \
  /nix/store/2galxqm43040kj2x5laqcfqzbxybiwhy-nemo-python-6.8.2 \
  /nix/store/7rxi3hfwmdfa9p0n41ha7rkr96l3fw8k-engrampa-1.28.7 \
  /nix/store/1qjz87fchd880f2j764dwn9dfgcpd50v-hypnotix-5.12 \
  /nix/store/5k02czbicqw0j9gq903ph1xaa9rjgsgd-eom-1.28.1 \
  /nix/store/asq88q36znc66cmmjry6rgqp7mhcq14l-mate-screensaver-1.28.1 \
  /nix/store/ijiw2nf2agpn1x0rqni7m1lmph0p7j22-nemo-6.8.6 \
  /nix/store/lcpwad62kzxkkvgzgk0fcflzrawmf9xv-cinnamon-6.8.6 \
  /nix/store/768qi9gf71dpyjzd63qwj5ai4gswlikj-mate-power-manager-1.28.1 \
  /nix/store/gx46nmd2sp28rhs7yx0v4dbw366z8792-superlight-1.0.7 \
  /nix/store/ix0wkq5agqkzf5x1baz7zi6yga9qlslm-xmonad-log-applet-mate-2.1.0-unstable-2017-09-15 \
  /nix/store/732543kxngsb5az7579srmpj9jsd6njs-mate-utils-1.28.3 \
  /nix/store/cknwfa90mc2qmrdzp2ans4js6x0066h4-timeshift-26.11.2-man \
  /nix/store/6fb3i9q5px2z795c77khfxjhzij07faa-xapp-3.4.4 \
  /nix/store/qqkwmmii3ha0wj1k4l8rvaz5xp13miv5-mate-control-center-1.28.2 \
  /nix/store/mq5rs8scl547nv7820am1y4614yxl6f7-mate-common-1.28.0 \
  /nix/store/nn0cjqy7lprs3mnd7r2qvjgrb9dhgqa4-xreader-4.6.12 \
  /nix/store/24mw2lb0zgihwwv2awh56s2mnah1rhv7-pluma-1.28.1 \
  /nix/store/qwkhf25r77q70vwzmwq1aqcja3wdbxs2-velocitty-1.1.2 \
  /nix/store/4002c5408y5kh9ma2lqvk312n6yv3fz9-python3.13-python-xapp-3.0.6 \
  /nix/store/llxr6iyjl1avkxpp9wijzd9yki36p3rv-mate-media-1.28.2 \
  /nix/store/nfzy3wqyk8sqfrgg9mh59039s64if50a-mate-panel-with-applets-1.28.7-man \
  /nix/store/d9azwpf7dvpn3fkwkbygfs7d4a6j24hh-marco-1.28.2 \
  /nix/store/nwwf5zc623q3iqjhk9lzglpk95wy3zsm-libmateweather-1.28.2 \
  /nix/store/1cc5k5m0ghgj7336dg80g1rhqd4c9ah7-mate-panel-with-applets-1.28.7 \
  /nix/store/bir0bsdxvr0dsnp7c61q5g3xsh82vzkq-mate-gsettings-overrides \
  /nix/store/znv8pnkhl3qg6as85l91n4gd9g5jhnsz-nemo-6.8.6-man \
  /nix/store/fg54am59ij2x51d3kq9rcs5grpnx48cw-mate-settings-daemon-wrapped-1.28.0-man \
  /nix/store/ml13wlhklsqyj617zg3lzydy99a3hkbx-xdg-desktop-portal-xapp-1.2.3 \
  /nix/store/p0k4lwi0l4k96ldqv0m50qmdaxks450d-cinnamon-session-6.8.0 \
  /nix/store/4xgg9i8prl29yw4j091gbkspy596zf36-mate-netbook-1.26.0-man \
  /nix/store/qki7ikaxlacx39csiai86nqgb6adza4n-xviewer-3.4.20 \
  /nix/store/l2j9clyd5q0zwv5ac51nblw8c0i1qw8f-xfce4-settings-4.20.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ig5zmqzglrdrw84a5kcasn28z1b60a08-libmateweather-1.28.2 \
  /nix/store/9i5rq2278s55x1h6kvjzwshlyl6s6s0v-mate-common-1.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 62 packages built:

- caja-with-extensions
- bulky
- ayatana-indicator-display
- cinnamon
- cinnamon-session
- clockenstein
- engrampa
- eom
- hypnotix
- libmateweather
- marco
- mate-applets
- mate-common
- mate-control-center
- mate-gsettings-overrides
- mate-indicator-applet
- cinnamon-screensaver
- mate-menus
- mate-netbook
- mate-notification-daemon
- mate-panel
- cinnamon-gsettings-overrides
- mate-power-manager
- mate-screensaver
- mate-sensors-applet
- mate-session-manager
- mate-settings-daemon-wrapped
- mate-system-monitor
- mate-terminal
- mate-tweak
- mate-utils
- mate-wayland-session
- mozo
- nemo
- mate-media
- nemo-preview
- nemo-python
- nemo-with-extensions
- pix
- pluma
- python313Packages.python-xapp
- python314Packages.python-xapp
- sticky
- superlight
- nemo-fileroller
- mate-panel-with-applets
- timeshift-minimal
- timeshift-unwrapped
- unfold
- velocitty
- themechanger
- xapp
- timeshift
- xdg-desktop-portal-xapp
- xed-editor
- xepub
- xfce4-settings
- xmonad-log-applet-mate
- xreader
- xviewer
- warpinator
- xapp-thumbnailers

---
### `aarch64-linux`

  :white_check_mark: 62 packages built:

- bulky
- ayatana-indicator-display
- caja-with-extensions
- cinnamon-gsettings-overrides
- cinnamon-session
- cinnamon
- engrampa
- cinnamon-screensaver
- eom
- libmateweather
- marco
- mate-applets
- mate-common
- mate-control-center
- mate-gsettings-overrides
- mate-indicator-applet
- mate-media
- mate-menus
- mate-netbook
- mate-notification-daemon
- mate-panel
- mate-panel-with-applets
- mate-power-manager
- mate-screensaver
- mate-sensors-applet
- mate-session-manager
- mate-settings-daemon-wrapped
- mate-system-monitor
- mate-terminal
- mate-tweak
- mate-utils
- mate-wayland-session
- mozo
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-with-extensions
- pix
- pluma
- clockenstein
- python314Packages.python-xapp
- sticky
- python313Packages.python-xapp
- themechanger
- superlight
- timeshift-minimal
- timeshift-unwrapped
- timeshift
- velocitty
- unfold
- xapp
- warpinator
- xdg-desktop-portal-xapp
- xed-editor
- xepub
- xfce4-settings
- xmonad-log-applet-mate
- xreader
- xviewer
- xapp-thumbnailers
- hypnotix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libmateweather
- mate-common
