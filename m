From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-{wenkai{,-tc,-screen},neoxihei}: remove to be replaced by lxgw-fonts
Date: Sun, 15 Feb 2026 14:23:43 +0000
Message-ID: <471872.c3904541418@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#issuecomment-3904541418
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260215142343.i59ENu8za0QmUyWLGXHwugU_V08EL6l15h1v5YNnOnU@z>

## `nixpkgs-review` result for [#471872](https://github.com/NixOS/nixpkgs/pull/471872)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471872`
Commit: [`b56320961224b4a86113a143f9def8961ef6cb59`](https://github.com/NixOS/nixpkgs/commit/b56320961224b4a86113a143f9def8961ef6cb59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b56320961224b4a86113a143f9def8961ef6cb59..pull/471872/head))
Merge: [`0b6c58f105c3fde185cf03692407051a3bcbd37a`](https://github.com/NixOS/nixpkgs/commit/0b6c58f105c3fde185cf03692407051a3bcbd37a)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/22036939000

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/hb9jzsp1h513qy6pjlaialpcs9qawwcm-lxgw-bright-code-gb-2.822 \
  /nix/store/lwrmcl9hddc8ssfj1p3750cqqypn8cdr-lxgw-bright-code-tc-2.822 \
  /nix/store/8q1r3vg0zzdv2zz1ifijpim0i0db857v-lxgw-bright-code-2.822 \
  /nix/store/zgyasg8i7v80fa57y91wpic9xnki5hh5-lxgw-bright-gb-5.527 \
  /nix/store/xpccgwhzik730kdpcb08ym7wmzlybf4p-lxgw-bright-tc-5.527 \
  /nix/store/pkfh07xcmg7jnnglg2xv786bw3yhqr47-lxgw-bright-5.527 \
  /nix/store/syjksmsnsyhzflw4ywz5zk91mfyssxgi-lxgw-fusionkai-jp-24.134 \
  /nix/store/f1cj8jlv6z9n1ylhmk0r8s9m4lxm2ny5-lxgw-fusionkai-tc-24.134 \
  /nix/store/qb84wx94qs802qsswgbklwiqvravzhka-lxgw-fusionkai-24.134 \
  /nix/store/s6qi93kbv05wddxyxp8vnnixm5jp7pkw-lxgw-marker-gothic-1.003 \
  /nix/store/q8adf37px2jlpzp0mj3pffbsdjn3fdrh-lxgw-neoxihei-code-1.241 \
  /nix/store/flwm39sg4hq5791xr3andvfyvz5arh8y-lxgw-neoxihei-plus-1.241 \
  /nix/store/laagnhwnz8xb6gzn73kcywv1jiipxfbx-lxgw-neoxihei-screen-full-26.02.09 \
  /nix/store/9vfy1xlj3vwwsffh1jp2cxhpzl9vm0z8-lxgw-neoxihei-screen-26.02.09 \
  /nix/store/a60aygi763wp3yi0zihz5v55f8smisns-lxgw-neoxihei-1.241 \
  /nix/store/gi99pr0pl17wi0ib0pilnf19yh70s45n-lxgw-neozhisong-plus-1.061 \
  /nix/store/clzbbk6cmqy5jihxlw42vgclgsmyqglr-lxgw-neozhisong-screen-full-26.02.09 \
  /nix/store/7i38c28wb116mpxvv6976nwk3zj19ml3-lxgw-neozhisong-screen-26.02.09 \
  /nix/store/54j6qra8xjdqpr0114dp3a9hm9k48khx-lxgw-neozhisong-1.061 \
  /nix/store/6scf2h0wcigpycgy2il2n5216488mzd6-lxgw-pengli-wenkai-1.029 \
  /nix/store/6yhl5fcl2fqyz304vr9wlmx9ygxygfw2-lxgw-wenkai-full-1.521 \
  /nix/store/5mnjq23kfi0sk3q0rwlf191ccbkw92s7-lxgw-wenkai-gb-full-1.521 \
  /nix/store/xjfpkifn7z2gb3nwfygsfq7sigwvlzc6-lxgw-wenkai-gb-light-1.521 \
  /nix/store/03qwwhz5xrpz3br5xdq93pwh554585r2-lxgw-wenkai-gb-lite-full-1.521 \
  /nix/store/v1ni8xrjg2qmbvn0654nymg0pn16szc5-lxgw-wenkai-gb-lite-light-1.521 \
  /nix/store/3xiizvz0h11gyz3hdllx27nypjp4zvsh-lxgw-wenkai-gb-lite-medium-1.521 \
  /nix/store/p6xkwaxixkhmhq7sn26zni3qcy83q2b4-lxgw-wenkai-gb-lite-1.521 \
  /nix/store/1ni9nv7z06z0j4iiy5kj0frbxmhci792-lxgw-wenkai-gb-medium-1.521 \
  /nix/store/hrc6yf2q53lmq8s3dnrvml6cgx0zbdhj-lxgw-wenkai-gb-screen-1.521 \
  /nix/store/z7bnk5qqcxm6adv5vr1j4rizdyx4az26-lxgw-wenkai-gb-1.521 \
  /nix/store/f3zigrj0igrzzhn69l3nhcgvx4pwyx14-lxgw-wenkai-kr-full-0.900 \
  /nix/store/3pcd3w0i015wxfi4dfb75jxy8h7xh4iv-lxgw-wenkai-kr-light-0.900 \
  /nix/store/p62yyibyvar7dwxv47qq4vpncl3r542l-lxgw-wenkai-kr-medium-0.900 \
  /nix/store/8lng29s15g8dzxgq6m42lcnggwrvvfba-lxgw-wenkai-kr-0.900 \
  /nix/store/ziil0i0223p5hg6s9zfihcqig8mfbdyw-lxgw-wenkai-light-1.521 \
  /nix/store/p7ci89vs3vsvgfngw79dvhc0lz0lynkv-lxgw-wenkai-lite-full-1.521 \
  /nix/store/fd3gj724m3ci04p1slcpcsyfqp6cmzyv-lxgw-wenkai-lite-light-1.521 \
  /nix/store/8sf91pxx805hywmbbpy44m1cc3a9bqgk-lxgw-wenkai-lite-medium-1.521 \
  /nix/store/as91hgagn4j8nmqw4li4zkvi01sv3q0y-lxgw-wenkai-lite-1.521 \
  /nix/store/g916n904jpjhgnigw4y5k81k1y7dxcb6-lxgw-wenkai-medium-1.521 \
  /nix/store/v8grcwpqhinjw29gw44nb4jcmifs1bih-lxgw-wenkai-mono-gb-light-1.521 \
  /nix/store/kw9cv527bngv6283hdn24f5dizx1idy6-lxgw-wenkai-mono-gb-lite-light-1.521 \
  /nix/store/vgpvcm1mg38j9d5n2vs9h34lksy2hgf9-lxgw-wenkai-mono-gb-lite-medium-1.521 \
  /nix/store/jmhr3yd3qipn1kyv9xcdxh1gm2irvghw-lxgw-wenkai-mono-gb-lite-1.521 \
  /nix/store/js5h1snz0hnhcqjfr5384b75j987hp8q-lxgw-wenkai-mono-gb-medium-1.521 \
  /nix/store/xzig03i2xy14gyr5cp6apz64d0kgs14q-lxgw-wenkai-mono-gb-screen-1.521 \
  /nix/store/w8kqn098s1nzfyg7x9f5w167d3d8jhik-lxgw-wenkai-mono-gb-1.521 \
  /nix/store/ygca01y7y0xgzlv6327h5qfsjb1x1yja-lxgw-wenkai-mono-kr-light-0.900 \
  /nix/store/qn78wdk5mwlh71arm8yr5m1g8jb0sz69-lxgw-wenkai-mono-kr-medium-0.900 \
  /nix/store/wxg3vsn25bwabw6pzr46hmrkzh78r5qi-lxgw-wenkai-mono-kr-0.900 \
  /nix/store/8wbfash1j63c2nhcn61rzkzal73v7j7y-lxgw-wenkai-mono-light-1.521 \
  /nix/store/8yhfbxbfrriri9rhw08g5y4yjwcngdn8-lxgw-wenkai-mono-lite-light-1.521 \
  /nix/store/fzj54i4xkryjlb0ylm0383144mbjx0w8-lxgw-wenkai-mono-lite-medium-1.521 \
  /nix/store/mbn6h4n40s7r4pwybz09rzvbhsqwmwv2-lxgw-wenkai-mono-lite-1.521 \
  /nix/store/hw4q6hpvmqsnsfjkzj4rl1c2srk91r7g-lxgw-wenkai-mono-medium-1.521 \
  /nix/store/fl7v3ah1934hzs1cyvw1z0mfx8cz4711-lxgw-wenkai-mono-screen-1.521 \
  /nix/store/dm2cznvl63cr0qsm255k667pylhv8na7-lxgw-wenkai-mono-tc-light-1.521 \
  /nix/store/iy4752ihh1msblb1vr40h2l856fac2cz-lxgw-wenkai-mono-tc-medium-1.521 \
  /nix/store/nc95g3h71yd8k054xybryaqh1h9i2fri-lxgw-wenkai-mono-tc-1.521 \
  /nix/store/qx0714q761s8f47xbq63d0cjz892kws7-lxgw-wenkai-mono-1.521 \
  /nix/store/4xphgwaxp45w92mz8697kbkv7nck34sr-lxgw-wenkai-screen-1.521 \
  /nix/store/7r5l5gfhns8sv3qilpb4jc7fyrkxk4jm-lxgw-wenkai-tc-full-1.521 \
  /nix/store/y7ard9ngfn16y5bfsfmg32zap1wyzj50-lxgw-wenkai-tc-light-1.521 \
  /nix/store/qy7mp27x3kxyrgpwf1945bl66j2dx08c-lxgw-wenkai-tc-medium-1.521 \
  /nix/store/yff9qbvighbj3jgync4qx4fspwdpsc5w-lxgw-wenkai-tc-1.521 \
  /nix/store/alh0900665yka41k7vjmrx20l0r5i39r-lxgw-wenkai-1.521 \
  /nix/store/5c1r0dzq2qi22ffgssdng0yjplad1wb9-lxgw-xiaolai-mono-3.126 \
  /nix/store/fnz5yw1n1fx67wialdjf5r5x2x51w4vh-lxgw-xiaolai-3.126 \
  /nix/store/x56wfb9znqp2mgs3q2liwgcd54pmqcw1-lxgw-xihei-classic-0.526 \
  /nix/store/c3dcam5sfp51ljnkjkmaz1ahr4gksaxg-lxgw-xihei-modern-0.526 \
  /nix/store/9m4w6pm4h43wwj1njy0pz1cpqff8yrgj-lxgw-yozai-Medium-0.868 \
  /nix/store/n5dz2ksaz9vw7f2irgc7qa44z55mhsny-lxgw-yozai-light-0.868 \
  /nix/store/j8n1zqvgd7f0qmb214qw57b57gvdhv3i-lxgw-yozai-0.868 \
  /nix/store/hgc2m3w997vm6s4qww60rca5fbzlw2zn-lxgw-zhenkai-gb-0.821 \
  /nix/store/zxkr63dx5nkinapv3w40c1aj9k7gvbf6-lxgw-zhenkai-gbk-0.821 \
  /nix/store/dqvjadbmi5d2vsp7smxd20qrr92845fk-lxgw-zhenkai-slab-gb-0.821 \
  /nix/store/9hbf44mrznn63zwvq5wqrvffszwp4va2-lxgw-zhisong-classic-0.525 \
  /nix/store/ijcyqhwsickckj25bg4agiidsp8qdgh3-lxgw-zhisong-modern-0.525
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/i3p09s7w20ld15vmfbfgrc1vaijprwhd-lxgw-bright-5.527 \
  /nix/store/4wdvsphygw0qimb9v105x6s8xwdlf82g-lxgw-bright-code-2.822 \
  /nix/store/c0lz4snixibqr9rw6nmn6ag5wwfv2srb-lxgw-bright-code-gb-2.822 \
  /nix/store/9hj55wy8xpfn82yswiwfrnywrm4ql6gw-lxgw-bright-code-tc-2.822 \
  /nix/store/fck0y5r4l1ylxc1pl8x16ygn09adhjlk-lxgw-bright-gb-5.527 \
  /nix/store/zh8crgnc05idrch5vhjdhp6q4adsbp3q-lxgw-bright-tc-5.527 \
  /nix/store/m4a2n2wb153s6a90i3xh3mg1dpdmdrjg-lxgw-fusionkai-24.134 \
  /nix/store/1ylssn51jaaky8wlrwmsckyx1n8b2ssw-lxgw-fusionkai-jp-24.134 \
  /nix/store/bnh486kd7mbbq304nb9crsgdy60shnca-lxgw-fusionkai-tc-24.134 \
  /nix/store/bhncdv8yj9a4jw1wxp37wnlrs1yng9q3-lxgw-marker-gothic-1.003 \
  /nix/store/rwx2y9wfs0h477a446qsxbcvsim4c1yz-lxgw-neoxihei-1.241 \
  /nix/store/rhj755pyhd349ih3iz5h9wcw0dksrbrj-lxgw-neoxihei-code-1.241 \
  /nix/store/k9hya0g17321az9889j188j74d0is4ff-lxgw-neoxihei-plus-1.241 \
  /nix/store/kdpy5j9j3nxck9j5jaq8rq6ay0vnagrg-lxgw-neoxihei-screen-26.02.09 \
  /nix/store/gqvk8jzyr32r20rqxawk87w5dc4xdcjg-lxgw-neoxihei-screen-full-26.02.09 \
  /nix/store/h2kmnyp2y5kiyia62h2gnn5zq4pni9dw-lxgw-neozhisong-1.061 \
  /nix/store/gg44vzmn8g8bk3fiywgb564qzvm62vd1-lxgw-neozhisong-plus-1.061 \
  /nix/store/a3f38kpaikibqpf8wc4a7c9lka2z8fcy-lxgw-neozhisong-screen-26.02.09 \
  /nix/store/6v2407rfsa8zgwafklsl59x23wx9fnsi-lxgw-neozhisong-screen-full-26.02.09 \
  /nix/store/fc7c24va8q7xx9fh17qrp4mdly98vd2x-lxgw-pengli-wenkai-1.029 \
  /nix/store/vzsb01paybr9dhmspqh8i3v0rjdl26g5-lxgw-wenkai-1.521 \
  /nix/store/9k43sf3fvksjg8h77i98garcssgnzfqp-lxgw-wenkai-full-1.521 \
  /nix/store/j4ma7vly77zjmlznsd76nrlrnan40v3p-lxgw-wenkai-gb-1.521 \
  /nix/store/5dbgzwb0s1vi8drgw5vzzl6zkmz305rv-lxgw-wenkai-gb-full-1.521 \
  /nix/store/06ard812zdajmxrmksrkvnv9jkx4wzx5-lxgw-wenkai-gb-light-1.521 \
  /nix/store/98v4x38r4m92jhl0ic7yvd77yn61yz0x-lxgw-wenkai-gb-lite-1.521 \
  /nix/store/zk1h0chf6i3s73v3n543sbdf0pdhi1kv-lxgw-wenkai-gb-lite-full-1.521 \
  /nix/store/7kkizwzh15hi2adw87949mq62l3xlv4s-lxgw-wenkai-gb-lite-light-1.521 \
  /nix/store/2l95kp13rxgnj2aj2d0a7j9924gs1k4j-lxgw-wenkai-gb-lite-medium-1.521 \
  /nix/store/fw1r1inrxaiphzl7pgrh02zkm62dh4az-lxgw-wenkai-gb-medium-1.521 \
  /nix/store/0vp3fd1dxmv7lcx4hs2sxjncyikhz46w-lxgw-wenkai-gb-screen-1.521 \
  /nix/store/d6nf7lag8cxxsh06qlb5zs9nj0f7ppiv-lxgw-wenkai-kr-0.900 \
  /nix/store/cs72h520q7wj0zv6a4s1lz2vg1qhnhln-lxgw-wenkai-kr-full-0.900 \
  /nix/store/3ks2wsn04i38y5hfh0rspdfdlcw8zdjf-lxgw-wenkai-kr-light-0.900 \
  /nix/store/irkvwk3dar0asmnx04wwilidvkrlc88c-lxgw-wenkai-kr-medium-0.900 \
  /nix/store/agkd4k9m1kda01dc2lfrppdm74sdlyw6-lxgw-wenkai-light-1.521 \
  /nix/store/2ja5k0l39vdgsciki4ylcw0brnfjlqlc-lxgw-wenkai-lite-1.521 \
  /nix/store/rmi7prslg2nfx85cqbli4pcpm27z63fi-lxgw-wenkai-lite-full-1.521 \
  /nix/store/73n01bx9709x4bhh1f4sag2kjx1af052-lxgw-wenkai-lite-light-1.521 \
  /nix/store/cfz8xx3ncg1zf84yf6jam028yychc4vn-lxgw-wenkai-lite-medium-1.521 \
  /nix/store/kbqz39bwxqkl1ckb0b0xkqjpip849gdw-lxgw-wenkai-medium-1.521 \
  /nix/store/4x0c4bv7vhbrjdlc24zav7sba09lk2xf-lxgw-wenkai-mono-1.521 \
  /nix/store/klzmiv9l7ymwd41ibwfrz4ynxjy6hmf3-lxgw-wenkai-mono-gb-1.521 \
  /nix/store/alvdqczrhg2rn867ib9l1ir399qk227m-lxgw-wenkai-mono-gb-light-1.521 \
  /nix/store/r10drkjb4ws6zx0rv9b6wrjx7bhl01fb-lxgw-wenkai-mono-gb-lite-1.521 \
  /nix/store/avlw45sgggmiw068nxdfgblnam1s9wr3-lxgw-wenkai-mono-gb-lite-light-1.521 \
  /nix/store/alj9jy0q5s9a5xql243sh9y1v242wlxk-lxgw-wenkai-mono-gb-lite-medium-1.521 \
  /nix/store/m8rfbjd45knqyci1zfdlp6nibvvbvh0a-lxgw-wenkai-mono-gb-medium-1.521 \
  /nix/store/s84znc5ap8flzcax0zrv7x9c0mk14wzz-lxgw-wenkai-mono-gb-screen-1.521 \
  /nix/store/gc4v1q1ip4zrc3c1c2p3k22086232kxk-lxgw-wenkai-mono-kr-0.900 \
  /nix/store/wbd97qr4ip6905m80b0acgkimzl7m89g-lxgw-wenkai-mono-kr-light-0.900 \
  /nix/store/rfrp2gk8v427j324ggap3mwi2dcx2z1m-lxgw-wenkai-mono-kr-medium-0.900 \
  /nix/store/0ykq95gqmh566jd31a4vxbi1mdzzr1bf-lxgw-wenkai-mono-light-1.521 \
  /nix/store/aj8p7m467bbqj4ks4g3blwyb3gj1z6n7-lxgw-wenkai-mono-lite-1.521 \
  /nix/store/0m86rm6lzfabgbkdsrwsyzbjv6d8v7w4-lxgw-wenkai-mono-lite-light-1.521 \
  /nix/store/3brxzwlcj26zdczagq28gklgmfd1bp3h-lxgw-wenkai-mono-lite-medium-1.521 \
  /nix/store/d8xmz9idi034i4f74l153p961jiq7mv4-lxgw-wenkai-mono-medium-1.521 \
  /nix/store/8wib0qr1l8l7fa5hgkbm9aj7askqbxaf-lxgw-wenkai-mono-screen-1.521 \
  /nix/store/fh49wkycnyghpdjzkhqkl6r3hqvm36dg-lxgw-wenkai-mono-tc-1.521 \
  /nix/store/qq7srsqa2wm2dwrl35idi9vq98cjjpv6-lxgw-wenkai-mono-tc-light-1.521 \
  /nix/store/jc1lnsfvi4dcsfxan31qzd2fkp23j578-lxgw-wenkai-mono-tc-medium-1.521 \
  /nix/store/f6zl7j9q0v29g4gjz4rpc7jffw33biz3-lxgw-wenkai-screen-1.521 \
  /nix/store/rkgdaj2zf4nbzzz00vyy9mmjwxkbaypg-lxgw-wenkai-tc-1.521 \
  /nix/store/g7wwx6swqylvn9k9ik0q50v43a0gyd6f-lxgw-wenkai-tc-full-1.521 \
  /nix/store/61c26cjkjac5vgl7f729mgwdjs0b769s-lxgw-wenkai-tc-light-1.521 \
  /nix/store/7n3wb8ksh6qwlfzw7w1vjz5ww5mw1552-lxgw-wenkai-tc-medium-1.521 \
  /nix/store/i92gpzd21a2rhp2f1pd1rqhcnplfxng9-lxgw-xiaolai-3.126 \
  /nix/store/72w4bl8i5l59p2flr0ipp6fygm1wnvb5-lxgw-xiaolai-mono-3.126 \
  /nix/store/x6l935gzv1qpxlw472npzss1jjjlmp1d-lxgw-xihei-classic-0.526 \
  /nix/store/9cjadljyivh97q3mqhgsclkw66bd883c-lxgw-xihei-modern-0.526 \
  /nix/store/vcxyp4azlp8g0w0cf4v6sc6p5w3yfwy4-lxgw-yozai-Medium-0.868 \
  /nix/store/qz6r4iwwl8mayw3dc6qwx3ad9nipwk37-lxgw-yozai-0.868 \
  /nix/store/z0x0s0yznga0yszsafhcpa61s3slbyzf-lxgw-yozai-light-0.868 \
  /nix/store/k1v9vwwcczxwa8462g7lr4g0xj0g52i4-lxgw-zhenkai-gb-0.821 \
  /nix/store/wag8vzdc5i7ln8ljrrwbyh91kkzx5lkl-lxgw-zhenkai-gbk-0.821 \
  /nix/store/kyj4lxih7ia4rp799gf2b6m9484zp9va-lxgw-zhenkai-slab-gb-0.821 \
  /nix/store/mj65bh3r9jq89qq6ghlkancbm4w70mfn-lxgw-zhisong-classic-0.525 \
  /nix/store/4shc7j8ilq91if705pgpzg7fpyn7akjx-lxgw-zhisong-modern-0.525
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471872-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/mlg68hj04p5wfh7b8xswk62x1gkn509y-lxgw-bright-code-gb-2.822 \
  /nix/store/f6x66i1bd93c3vf4x9wqa8wnd7slvi4i-lxgw-bright-code-tc-2.822 \
  /nix/store/y37n2plm9wz359l0mx9ws22h6vqjkjff-lxgw-bright-code-2.822 \
  /nix/store/xpvwh1jah162n60d4w5rajk0lpgr9q44-lxgw-bright-gb-5.527 \
  /nix/store/ppsd527kj11mgjjrzhwb8yqsgcm6nwfi-lxgw-bright-tc-5.527 \
  /nix/store/1kqcrfvm1hy3qf39rwzh3fxblwqqz83b-lxgw-bright-5.527 \
  /nix/store/fnq7y4gxhkni3vlv491avp7ya9fp9dhq-lxgw-fusionkai-jp-24.134 \
  /nix/store/qli0aivj1ysan49c1ir8rvhd8pddiyd9-lxgw-fusionkai-tc-24.134 \
  /nix/store/i02xr8y6l0ygxbyvkf84dj3sbbz6s5cm-lxgw-fusionkai-24.134 \
  /nix/store/f8f1pvvww6vckkx5skd165sahg1niflh-lxgw-marker-gothic-1.003 \
  /nix/store/gs59ggn4sg39nyq2ls3dmzsvjkqbn7id-lxgw-neoxihei-code-1.241 \
  /nix/store/hv3rf9r5vwz6qw44ncxa2pl95m159dwn-lxgw-neoxihei-plus-1.241 \
  /nix/store/kvc57l8fzjzs9z3nhgkv4mfkc9n34hw0-lxgw-neoxihei-screen-full-26.02.09 \
  /nix/store/hwsm2axzgzccphx2q8hki0giaqbi315l-lxgw-neoxihei-screen-26.02.09 \
  /nix/store/42p1df0sls6bs4717qc7aix91hdrpzmx-lxgw-neoxihei-1.241 \
  /nix/store/ms20sz8yfyyvjmzxwi3w52rsvify0y79-lxgw-neozhisong-plus-1.061 \
  /nix/store/4684n89zfqr8v63g2h86nh03i42lh3h9-lxgw-neozhisong-screen-full-26.02.09 \
  /nix/store/a1c7ra4nd4kwxsbjvy038kdhy5j2fq4j-lxgw-neozhisong-screen-26.02.09 \
  /nix/store/81lmp30r5riqj45agbrwzrdg7mc2cdmv-lxgw-neozhisong-1.061 \
  /nix/store/b2gzaarl39lg1fxq7ysw247bb98hvgb2-lxgw-pengli-wenkai-1.029 \
  /nix/store/35zcl0fwinrk3lv1k087i8ip88n7wz69-lxgw-wenkai-full-1.521 \
  /nix/store/xlfpzhbp7lkvayw4vr06zy2zcbp6pxgx-lxgw-wenkai-gb-full-1.521 \
  /nix/store/9nn9qssbkbcd6v7sn7cayqifbca1sfax-lxgw-wenkai-gb-light-1.521 \
  /nix/store/pgxmky3z57dpdfgsgz49mzrr75373k37-lxgw-wenkai-gb-lite-full-1.521 \
  /nix/store/xn0hkwvdmda3gsar2nmfn8vsajv48q27-lxgw-wenkai-gb-lite-light-1.521 \
  /nix/store/sz1js5cwjl6my72z6pnnicqzn0d6imgb-lxgw-wenkai-gb-lite-medium-1.521 \
  /nix/store/4502bq8g8lmw2x64sg53vgj2ym4ra153-lxgw-wenkai-gb-lite-1.521 \
  /nix/store/vl6b4jdf0wy125j1fz53hynshv8zf5yy-lxgw-wenkai-gb-medium-1.521 \
  /nix/store/b0vqydsmp3rvmhsvv80fcd310v766lcw-lxgw-wenkai-gb-screen-1.521 \
  /nix/store/6ap8bvbbdcspwlca7dsimw984nb318y0-lxgw-wenkai-gb-1.521 \
  /nix/store/wnx4vxjz34jy1qxnqzy25fqv73hi70gg-lxgw-wenkai-kr-full-0.900 \
  /nix/store/0ky341zna55z0idvlvr34jldcgdccqvc-lxgw-wenkai-kr-light-0.900 \
  /nix/store/n8p1j0hc7w1ksf0f0gqv2kp8sg31pg8q-lxgw-wenkai-kr-medium-0.900 \
  /nix/store/xrz4lgs3p4w22ikmdwfzw1q3d74lf97k-lxgw-wenkai-kr-0.900 \
  /nix/store/b3knq482mdqdwgrg0m5palgxfjjlps5k-lxgw-wenkai-light-1.521 \
  /nix/store/1v7malba98h59c5gdqwm4qp3rbwjlswl-lxgw-wenkai-lite-full-1.521 \
  /nix/store/vqkbb1j5ibiw0f5z4cp60rqshh598mjs-lxgw-wenkai-lite-light-1.521 \
  /nix/store/aijh2qldhk7cvmw44188vdgzpj3g6pi7-lxgw-wenkai-lite-medium-1.521 \
  /nix/store/yibr684nk6g4l8jn7wcy093rykznbpza-lxgw-wenkai-lite-1.521 \
  /nix/store/nzrr9r01yajbfi2vf7ki6x5fsqb6ysk4-lxgw-wenkai-medium-1.521 \
  /nix/store/30c8vvddb37rh2m6r65bgc0cvyfkh349-lxgw-wenkai-mono-gb-light-1.521 \
  /nix/store/7bpyqdnpviwgfzqwzgbrfjxmqw1sc9ay-lxgw-wenkai-mono-gb-lite-light-1.521 \
  /nix/store/adrb6k06yyqyvj4974saw9a6gkwm0qjf-lxgw-wenkai-mono-gb-lite-medium-1.521 \
  /nix/store/m9dzb93hx5ikpfkx34wzr47535vl0w66-lxgw-wenkai-mono-gb-lite-1.521 \
  /nix/store/vbihfjhppgl7hsbdlzp0rknjzsafr2fl-lxgw-wenkai-mono-gb-medium-1.521 \
  /nix/store/448l8lnyprvjkj5fkyvvwwvw9cjm46rc-lxgw-wenkai-mono-gb-screen-1.521 \
  /nix/store/vz35w3mmnyzvrkx51a6fr4dj4j3b9jfh-lxgw-wenkai-mono-gb-1.521 \
  /nix/store/v0yplxkm4aqyxy85npg4h0fka33y91mb-lxgw-wenkai-mono-kr-light-0.900 \
  /nix/store/i51jmkidfb69msjkzzwfj9jbwgqhpnn8-lxgw-wenkai-mono-kr-medium-0.900 \
  /nix/store/wlm4vj28b1nc71n8a3rdbd7pzmy9fc4g-lxgw-wenkai-mono-kr-0.900 \
  /nix/store/8x797vqn8gr8vbvpbsjpazbvd6jrr1zs-lxgw-wenkai-mono-light-1.521 \
  /nix/store/6i7aq1dcm1w3hzmgv1i4yhx7l66gczri-lxgw-wenkai-mono-lite-light-1.521 \
  /nix/store/invdaj58lah4l3qc00cw7wjqk8q6zw00-lxgw-wenkai-mono-lite-medium-1.521 \
  /nix/store/2659bqnlrmkvh44whfxz93rwbmmjc3sz-lxgw-wenkai-mono-lite-1.521 \
  /nix/store/3v5rv3567sj0ybl34xj1yqkv3kb6ppjs-lxgw-wenkai-mono-medium-1.521 \
  /nix/store/zpmnrgqm202kjjr6pjy4z7lpmy3hb9fv-lxgw-wenkai-mono-screen-1.521 \
  /nix/store/2dw3cz5kgz5mgpkddn3idc24smj9y5xq-lxgw-wenkai-mono-tc-light-1.521 \
  /nix/store/jh0rdszdjfysrzzxvs9y6fl4gnpxdmxr-lxgw-wenkai-mono-tc-medium-1.521 \
  /nix/store/hclkf2nmjbhr1c89pcwv1sgpwqih3nvi-lxgw-wenkai-mono-tc-1.521 \
  /nix/store/argjnr0xnk8mb1w6w51rbc2vshagp1s7-lxgw-wenkai-mono-1.521 \
  /nix/store/hbfkxw2k2ys1sw38lh45bjvrj4qg4bh4-lxgw-wenkai-screen-1.521 \
  /nix/store/2h2vnq4md7k0la1v8j0yd3xs1bzkwk8z-lxgw-wenkai-tc-full-1.521 \
  /nix/store/fyin33wflblgjkj91p9rgwbvikh1iwzp-lxgw-wenkai-tc-light-1.521 \
  /nix/store/vbzkv8phxp2g2c9p2cd50bisnmzlcn59-lxgw-wenkai-tc-medium-1.521 \
  /nix/store/qk7jkxw30zjpxnggrh4nxas43pih9d29-lxgw-wenkai-tc-1.521 \
  /nix/store/fjdximb6j1yjaqn83b4dvkd8p0wwwd6m-lxgw-wenkai-1.521 \
  /nix/store/0qhvdy8br4yglv5ml73gby0f9ywama89-lxgw-xiaolai-mono-3.126 \
  /nix/store/f23x7c8g431dsa4v6bdp8137l4qxv9kj-lxgw-xiaolai-3.126 \
  /nix/store/4ny2x7d7lvcrcg1mdh3b6p2qq0glz16k-lxgw-xihei-classic-0.526 \
  /nix/store/1q8qa63k32bymgqzv4ix826fsgmzqc7c-lxgw-xihei-modern-0.526 \
  /nix/store/i4ndhqk5abg774wd2f2myshbw2lpfinv-lxgw-yozai-light-0.868 \
  /nix/store/4kv8khacq648q9nzm5fc0srniqiy92l1-lxgw-yozai-Medium-0.868 \
  /nix/store/5yjf57p4khrx59s15v76xz476c62fmx0-lxgw-yozai-0.868 \
  /nix/store/klxh782mxiav1x2js3m9v6vl7888r752-lxgw-zhenkai-gb-0.821 \
  /nix/store/lhlnx239kdgzw8ls8ds678hxbll0j0bz-lxgw-zhenkai-gbk-0.821 \
  /nix/store/7fq485x01q1d8cbmgrrdvbyn933g798z-lxgw-zhenkai-slab-gb-0.821 \
  /nix/store/pnkb3yp7bikzzyxsfcbam4096cw22djl-lxgw-zhisong-classic-0.525 \
  /nix/store/hcba6w7gmfv7n3p0ydbyy5a6871ni4r1-lxgw-zhisong-modern-0.525
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/2n99jq0hv6hh5kysp9y35w0cmpprgxyd-lxgw-bright-5.527 \
  /nix/store/a2nb74jx4hvzscng31pwkh5cvj2ic8ga-lxgw-bright-code-2.822 \
  /nix/store/bhcw4pf834l28ly8136w7053fkivkjz4-lxgw-bright-code-gb-2.822 \
  /nix/store/ldqg674h6in9n3igz5xy0nr96pwd04jc-lxgw-bright-code-tc-2.822 \
  /nix/store/pqrmgd21gzxxfj1cwmf680xmzkb226pq-lxgw-bright-gb-5.527 \
  /nix/store/hyri3dskybb3i2433yn4f5fwqm3nb6vf-lxgw-bright-tc-5.527 \
  /nix/store/r2pc9mmy1wqhqrsiswfj9rcl7l8zk89z-lxgw-fusionkai-24.134 \
  /nix/store/s0vdlx9fdx54qshkdaj64l6i9lrbqqga-lxgw-fusionkai-jp-24.134 \
  /nix/store/ax04m77nfmir32bzkssn116mwdbjzc11-lxgw-fusionkai-tc-24.134 \
  /nix/store/aj6s03pn364ys7lc8h3kfc3ks9dabb73-lxgw-marker-gothic-1.003 \
  /nix/store/2av1y0q94na87664f8cy9dwq2jngzlbm-lxgw-neoxihei-1.241 \
  /nix/store/lg3rammp7i2izf9z56j5pkww1nmyvw19-lxgw-neoxihei-code-1.241 \
  /nix/store/wdm530s55zx3k8ynq412d425avlkn6fh-lxgw-neoxihei-plus-1.241 \
  /nix/store/vblhv2wkaaf4hx170zq1nwk976dsr1vw-lxgw-neoxihei-screen-26.02.09 \
  /nix/store/31khjf6p2jnbck2rwhsnilp98iwlvsn8-lxgw-neoxihei-screen-full-26.02.09 \
  /nix/store/h0ad5nmflw75z0wcd2d4j9az0qxxisf7-lxgw-neozhisong-1.061 \
  /nix/store/ag6q35qp6b2v6q1vp1i30g36aw9nn42k-lxgw-neozhisong-plus-1.061 \
  /nix/store/26ddq2bzv83a51p72wqldv3ic2h32833-lxgw-neozhisong-screen-26.02.09 \
  /nix/store/khkf9ksa6lvgvkivyfns5jm6sccyapv8-lxgw-neozhisong-screen-full-26.02.09 \
  /nix/store/wdy8285q4vh96mvsxvchxhikzrawqzkh-lxgw-pengli-wenkai-1.029 \
  /nix/store/wg7rh3kxznh2wn1h3qqljhf9g06hnc6m-lxgw-wenkai-1.521 \
  /nix/store/hidgc35ln0ihzxf0ciaaii8q1x65gcfv-lxgw-wenkai-full-1.521 \
  /nix/store/c1fymfy52azxgdx9gi8kn0vhk9ar0bk2-lxgw-wenkai-gb-1.521 \
  /nix/store/0jfad3dpmcrpmhhymkncgyyhlvd81k00-lxgw-wenkai-gb-full-1.521 \
  /nix/store/1grik7hp4i6l79ln7f1d6pdi73m2w7q6-lxgw-wenkai-gb-light-1.521 \
  /nix/store/zxi8nsrz5hczhc54qrzkavz5z733f809-lxgw-wenkai-gb-lite-1.521 \
  /nix/store/a7fam350myg54l1lxpaf17j4qg6y4820-lxgw-wenkai-gb-lite-full-1.521 \
  /nix/store/j3zvj1ypy2kjx9250s0xv23nhhs32kxv-lxgw-wenkai-gb-lite-light-1.521 \
  /nix/store/3wr5h87yi47v0sp5sxdjwzbb8r41w2i4-lxgw-wenkai-gb-lite-medium-1.521 \
  /nix/store/laxzh3v3aq0qxa3li3vpshfbylid0l29-lxgw-wenkai-gb-medium-1.521 \
  /nix/store/w5z2haqvkj0sy886wgnmynkyxbzrf1id-lxgw-wenkai-gb-screen-1.521 \
  /nix/store/s44hfciv7c6k3jrlm0v2ypxp10r2dlmk-lxgw-wenkai-kr-0.900 \
  /nix/store/cs5qc1yixysdfvk3138xr0prp5lxdgnd-lxgw-wenkai-kr-full-0.900 \
  /nix/store/1kv5s8mcg0xm9rn6nhqkqraafxc99nxx-lxgw-wenkai-kr-light-0.900 \
  /nix/store/lx2n179hipjc0ljqrix2pvbr5jlc2l7g-lxgw-wenkai-kr-medium-0.900 \
  /nix/store/lm9m0g2xsxxb9v62dcc504l8qq3xbfm0-lxgw-wenkai-light-1.521 \
  /nix/store/g642l2bc2y084sjqvdnb18ssn29j8xkm-lxgw-wenkai-lite-1.521 \
  /nix/store/64whg1qjf1gvx1n8i4amqrkbwnbx268v-lxgw-wenkai-lite-full-1.521 \
  /nix/store/gyrm3hm2bpwgl34g4xg46shq62ypxy2s-lxgw-wenkai-lite-light-1.521 \
  /nix/store/9f49i0wqhr5a44jrkz1cs1vfn639qgb4-lxgw-wenkai-lite-medium-1.521 \
  /nix/store/8ad0q8ki1gfvbfxv9xxmr8965fdqx7gk-lxgw-wenkai-medium-1.521 \
  /nix/store/cxj0vjzrnm1yyy552p2vk4izmskaryxz-lxgw-wenkai-mono-1.521 \
  /nix/store/7lsk4z13z83kpnr7w0pz91rr43dw6zv9-lxgw-wenkai-mono-gb-1.521 \
  /nix/store/a2wmc99l8impy0brgb7alq8jp21yi2yh-lxgw-wenkai-mono-gb-light-1.521 \
  /nix/store/xgv2ny52g76n445w93c11syqgiva6g36-lxgw-wenkai-mono-gb-lite-1.521 \
  /nix/store/7gx9a95ybzwrp2dwlh8kvdkczh8dia97-lxgw-wenkai-mono-gb-lite-light-1.521 \
  /nix/store/iv43ps0dd5i58rpfl1qkklxzi0nnddcj-lxgw-wenkai-mono-gb-lite-medium-1.521 \
  /nix/store/74dj7lliv730drqhj1v30qxnbf93gqbm-lxgw-wenkai-mono-gb-medium-1.521 \
  /nix/store/nk7l427qa5v0abpnzpx7kvw46d7xx994-lxgw-wenkai-mono-gb-screen-1.521 \
  /nix/store/dpz7nhck2h7czls5wri6pn8n90jnzsc0-lxgw-wenkai-mono-kr-0.900 \
  /nix/store/n3w5i41mns4z6zrd5ykp3zadwljhk3gj-lxgw-wenkai-mono-kr-light-0.900 \
  /nix/store/cqycaa97ni3z9zkca0cj004259y700a2-lxgw-wenkai-mono-kr-medium-0.900 \
  /nix/store/ix94w666d7s8cra1d7al0yfd2w6m6s71-lxgw-wenkai-mono-light-1.521 \
  /nix/store/95byjn1imdgy8rwzkw5mn51fvi7x0yv6-lxgw-wenkai-mono-lite-1.521 \
  /nix/store/h3kji2vpw02f2pf15sbry0pcf6dnlcqa-lxgw-wenkai-mono-lite-light-1.521 \
  /nix/store/cd13k92097959nra4p7xj03z2gjl5fj3-lxgw-wenkai-mono-lite-medium-1.521 \
  /nix/store/h7l4jry36dmlpalhfjbjwfgrkk8df8qx-lxgw-wenkai-mono-medium-1.521 \
  /nix/store/5h6hvs7yaf2vqrjvsmvv6cdxyk7cmhx6-lxgw-wenkai-mono-screen-1.521 \
  /nix/store/9gfj0iyz35nis52k00xgmb66a9zw1b1n-lxgw-wenkai-mono-tc-1.521 \
  /nix/store/vx9fa1bxks673ppfc5r4x9vzapww9c98-lxgw-wenkai-mono-tc-light-1.521 \
  /nix/store/p489adiqpva8whk30p1wr4d51fp90pqk-lxgw-wenkai-mono-tc-medium-1.521 \
  /nix/store/v8fanhmrkg833rn898kisjkrgawy6jcm-lxgw-wenkai-screen-1.521 \
  /nix/store/0b4py0156whhr6d22wy2qvwdkf64kj80-lxgw-wenkai-tc-1.521 \
  /nix/store/wyzqi5f2xjcz3drs5k89cizp37a4n3b2-lxgw-wenkai-tc-full-1.521 \
  /nix/store/vbl50qypf015nv7vf3fh5zjjfns2gyxm-lxgw-wenkai-tc-light-1.521 \
  /nix/store/k3qq9b8vbf5c10qzghciz8vv1y3xqf4k-lxgw-wenkai-tc-medium-1.521 \
  /nix/store/jjs019wg17bdz6d2y54kzc81nk1kl89a-lxgw-xiaolai-3.126 \
  /nix/store/yj292kxbm33jrhdqqg6k59jjvv1yv1j7-lxgw-xiaolai-mono-3.126 \
  /nix/store/zmrfxhfxsbyykhj8322lf323iijj5hfm-lxgw-xihei-classic-0.526 \
  /nix/store/sys7i0aslw1h0pj3rgg6s54g7c999daq-lxgw-xihei-modern-0.526 \
  /nix/store/4y6x5b6lbn00wb1i81cwzlrb87lw05h8-lxgw-yozai-0.868 \
  /nix/store/rlcifnxazlvh0g7frzpzzf2rgx2lcka2-lxgw-yozai-light-0.868 \
  /nix/store/q03a3h9i3xyjjplc7ihbk8y2yda8gjyn-lxgw-yozai-Medium-0.868 \
  /nix/store/49bbi4ximh6817ccmyw3jqjlnh329ns4-lxgw-zhenkai-gb-0.821 \
  /nix/store/cnzxa33s4wvnnr6ayp3dg0s2vwgw7x9h-lxgw-zhenkai-gbk-0.821 \
  /nix/store/r11jyk081afhx5p5hc8527ilqzgiqywr-lxgw-zhenkai-slab-gb-0.821 \
  /nix/store/mc4q2araisafa4j2w2r0vsaia7086p80-lxgw-zhisong-classic-0.525 \
  /nix/store/42s052clkh7lybgp4f4wl8xvq3v53c34-lxgw-zhisong-modern-0.525
```
---
### `x86_64-linux`

  :white_check_mark: 78 packages built:

- lxgw-fonts.bright
- lxgw-fonts.bright-code
- lxgw-fonts.bright-code-gb
- lxgw-fonts.bright-code-tc
- lxgw-fonts.bright-gb
- lxgw-fonts.bright-tc
- lxgw-fonts.fusionkai
- lxgw-fonts.fusionkai-jp
- lxgw-fonts.fusionkai-tc
- lxgw-fonts.marker-gothic
- lxgw-fonts.neoxihei
- lxgw-fonts.neoxihei-code
- lxgw-fonts.neoxihei-plus
- lxgw-fonts.neoxihei-screen
- lxgw-fonts.neoxihei-screen-full
- lxgw-fonts.neozhisong
- lxgw-fonts.neozhisong-plus
- lxgw-fonts.neozhisong-screen
- lxgw-fonts.neozhisong-screen-full
- lxgw-fonts.pengli-wenkai
- lxgw-fonts.wenkai
- lxgw-fonts.wenkai-full
- lxgw-fonts.wenkai-gb
- lxgw-fonts.wenkai-gb-full
- lxgw-fonts.wenkai-gb-light
- lxgw-fonts.wenkai-gb-lite
- lxgw-fonts.wenkai-gb-lite-full
- lxgw-fonts.wenkai-gb-lite-light
- lxgw-fonts.wenkai-gb-lite-medium
- lxgw-fonts.wenkai-gb-medium
- lxgw-fonts.wenkai-gb-screen
- lxgw-fonts.wenkai-kr
- lxgw-fonts.wenkai-kr-full
- lxgw-fonts.wenkai-kr-light
- lxgw-fonts.wenkai-kr-medium
- lxgw-fonts.wenkai-light
- lxgw-fonts.wenkai-lite
- lxgw-fonts.wenkai-lite-full
- lxgw-fonts.wenkai-lite-light
- lxgw-fonts.wenkai-lite-medium
- lxgw-fonts.wenkai-medium
- lxgw-fonts.wenkai-mono
- lxgw-fonts.wenkai-mono-gb
- lxgw-fonts.wenkai-mono-gb-light
- lxgw-fonts.wenkai-mono-gb-lite
- lxgw-fonts.wenkai-mono-gb-lite-light
- lxgw-fonts.wenkai-mono-gb-lite-medium
- lxgw-fonts.wenkai-mono-gb-medium
- lxgw-fonts.wenkai-mono-gb-screen
- lxgw-fonts.wenkai-mono-kr
- lxgw-fonts.wenkai-mono-kr-light
- lxgw-fonts.wenkai-mono-kr-medium
- lxgw-fonts.wenkai-mono-light
- lxgw-fonts.wenkai-mono-lite
- lxgw-fonts.wenkai-mono-lite-light
- lxgw-fonts.wenkai-mono-lite-medium
- lxgw-fonts.wenkai-mono-medium
- lxgw-fonts.wenkai-mono-screen
- lxgw-fonts.wenkai-mono-tc
- lxgw-fonts.wenkai-mono-tc-light
- lxgw-fonts.wenkai-mono-tc-medium
- lxgw-fonts.wenkai-screen
- lxgw-fonts.wenkai-tc
- lxgw-fonts.wenkai-tc-full
- lxgw-fonts.wenkai-tc-light
- lxgw-fonts.wenkai-tc-medium
- lxgw-fonts.xiaolai
- lxgw-fonts.xiaolai-mono
- lxgw-fonts.xihei-classic
- lxgw-fonts.xihei-modern
- lxgw-fonts.yozai
- lxgw-fonts.yozai-Medium
- lxgw-fonts.yozai-light
- lxgw-fonts.zhenkai-gb
- lxgw-fonts.zhenkai-gbk
- lxgw-fonts.zhenkai-slab-gb
- lxgw-fonts.zhisong-classic
- lxgw-fonts.zhisong-modern

---
### `aarch64-linux`

  :white_check_mark: 78 packages built:

- lxgw-fonts.bright
- lxgw-fonts.bright-code
- lxgw-fonts.bright-code-gb
- lxgw-fonts.bright-code-tc
- lxgw-fonts.bright-gb
- lxgw-fonts.bright-tc
- lxgw-fonts.fusionkai
- lxgw-fonts.fusionkai-jp
- lxgw-fonts.fusionkai-tc
- lxgw-fonts.marker-gothic
- lxgw-fonts.neoxihei
- lxgw-fonts.neoxihei-code
- lxgw-fonts.neoxihei-plus
- lxgw-fonts.neoxihei-screen
- lxgw-fonts.neoxihei-screen-full
- lxgw-fonts.neozhisong
- lxgw-fonts.neozhisong-plus
- lxgw-fonts.neozhisong-screen
- lxgw-fonts.neozhisong-screen-full
- lxgw-fonts.pengli-wenkai
- lxgw-fonts.wenkai
- lxgw-fonts.wenkai-full
- lxgw-fonts.wenkai-gb
- lxgw-fonts.wenkai-gb-full
- lxgw-fonts.wenkai-gb-light
- lxgw-fonts.wenkai-gb-lite
- lxgw-fonts.wenkai-gb-lite-full
- lxgw-fonts.wenkai-gb-lite-light
- lxgw-fonts.wenkai-gb-lite-medium
- lxgw-fonts.wenkai-gb-medium
- lxgw-fonts.wenkai-gb-screen
- lxgw-fonts.wenkai-kr
- lxgw-fonts.wenkai-kr-full
- lxgw-fonts.wenkai-kr-light
- lxgw-fonts.wenkai-kr-medium
- lxgw-fonts.wenkai-light
- lxgw-fonts.wenkai-lite
- lxgw-fonts.wenkai-lite-full
- lxgw-fonts.wenkai-lite-light
- lxgw-fonts.wenkai-lite-medium
- lxgw-fonts.wenkai-medium
- lxgw-fonts.wenkai-mono
- lxgw-fonts.wenkai-mono-gb
- lxgw-fonts.wenkai-mono-gb-light
- lxgw-fonts.wenkai-mono-gb-lite
- lxgw-fonts.wenkai-mono-gb-lite-light
- lxgw-fonts.wenkai-mono-gb-lite-medium
- lxgw-fonts.wenkai-mono-gb-medium
- lxgw-fonts.wenkai-mono-gb-screen
- lxgw-fonts.wenkai-mono-kr
- lxgw-fonts.wenkai-mono-kr-light
- lxgw-fonts.wenkai-mono-kr-medium
- lxgw-fonts.wenkai-mono-light
- lxgw-fonts.wenkai-mono-lite
- lxgw-fonts.wenkai-mono-lite-light
- lxgw-fonts.wenkai-mono-lite-medium
- lxgw-fonts.wenkai-mono-medium
- lxgw-fonts.wenkai-mono-screen
- lxgw-fonts.wenkai-mono-tc
- lxgw-fonts.wenkai-mono-tc-light
- lxgw-fonts.wenkai-mono-tc-medium
- lxgw-fonts.wenkai-screen
- lxgw-fonts.wenkai-tc
- lxgw-fonts.wenkai-tc-full
- lxgw-fonts.wenkai-tc-light
- lxgw-fonts.wenkai-tc-medium
- lxgw-fonts.xiaolai
- lxgw-fonts.xiaolai-mono
- lxgw-fonts.xihei-classic
- lxgw-fonts.xihei-modern
- lxgw-fonts.yozai
- lxgw-fonts.yozai-Medium
- lxgw-fonts.yozai-light
- lxgw-fonts.zhenkai-gb
- lxgw-fonts.zhenkai-gbk
- lxgw-fonts.zhenkai-slab-gb
- lxgw-fonts.zhisong-classic
- lxgw-fonts.zhisong-modern

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 78 packages built:

- lxgw-fonts.bright
- lxgw-fonts.bright-code
- lxgw-fonts.bright-code-gb
- lxgw-fonts.bright-code-tc
- lxgw-fonts.bright-gb
- lxgw-fonts.bright-tc
- lxgw-fonts.fusionkai
- lxgw-fonts.fusionkai-jp
- lxgw-fonts.fusionkai-tc
- lxgw-fonts.marker-gothic
- lxgw-fonts.neoxihei
- lxgw-fonts.neoxihei-code
- lxgw-fonts.neoxihei-plus
- lxgw-fonts.neoxihei-screen
- lxgw-fonts.neoxihei-screen-full
- lxgw-fonts.neozhisong
- lxgw-fonts.neozhisong-plus
- lxgw-fonts.neozhisong-screen
- lxgw-fonts.neozhisong-screen-full
- lxgw-fonts.pengli-wenkai
- lxgw-fonts.wenkai
- lxgw-fonts.wenkai-full
- lxgw-fonts.wenkai-gb
- lxgw-fonts.wenkai-gb-full
- lxgw-fonts.wenkai-gb-light
- lxgw-fonts.wenkai-gb-lite
- lxgw-fonts.wenkai-gb-lite-full
- lxgw-fonts.wenkai-gb-lite-light
- lxgw-fonts.wenkai-gb-lite-medium
- lxgw-fonts.wenkai-gb-medium
- lxgw-fonts.wenkai-gb-screen
- lxgw-fonts.wenkai-kr
- lxgw-fonts.wenkai-kr-full
- lxgw-fonts.wenkai-kr-light
- lxgw-fonts.wenkai-kr-medium
- lxgw-fonts.wenkai-light
- lxgw-fonts.wenkai-lite
- lxgw-fonts.wenkai-lite-full
- lxgw-fonts.wenkai-lite-light
- lxgw-fonts.wenkai-lite-medium
- lxgw-fonts.wenkai-medium
- lxgw-fonts.wenkai-mono
- lxgw-fonts.wenkai-mono-gb
- lxgw-fonts.wenkai-mono-gb-light
- lxgw-fonts.wenkai-mono-gb-lite
- lxgw-fonts.wenkai-mono-gb-lite-light
- lxgw-fonts.wenkai-mono-gb-lite-medium
- lxgw-fonts.wenkai-mono-gb-medium
- lxgw-fonts.wenkai-mono-gb-screen
- lxgw-fonts.wenkai-mono-kr
- lxgw-fonts.wenkai-mono-kr-light
- lxgw-fonts.wenkai-mono-kr-medium
- lxgw-fonts.wenkai-mono-light
- lxgw-fonts.wenkai-mono-lite
- lxgw-fonts.wenkai-mono-lite-light
- lxgw-fonts.wenkai-mono-lite-medium
- lxgw-fonts.wenkai-mono-medium
- lxgw-fonts.wenkai-mono-screen
- lxgw-fonts.wenkai-mono-tc
- lxgw-fonts.wenkai-mono-tc-light
- lxgw-fonts.wenkai-mono-tc-medium
- lxgw-fonts.wenkai-screen
- lxgw-fonts.wenkai-tc
- lxgw-fonts.wenkai-tc-full
- lxgw-fonts.wenkai-tc-light
- lxgw-fonts.wenkai-tc-medium
- lxgw-fonts.xiaolai
- lxgw-fonts.xiaolai-mono
- lxgw-fonts.xihei-classic
- lxgw-fonts.xihei-modern
- lxgw-fonts.yozai
- lxgw-fonts.yozai-Medium
- lxgw-fonts.yozai-light
- lxgw-fonts.zhenkai-gb
- lxgw-fonts.zhenkai-gbk
- lxgw-fonts.zhenkai-slab-gb
- lxgw-fonts.zhisong-classic
- lxgw-fonts.zhisong-modern

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 78 packages built:

- lxgw-fonts.bright
- lxgw-fonts.bright-code
- lxgw-fonts.bright-code-gb
- lxgw-fonts.bright-code-tc
- lxgw-fonts.bright-gb
- lxgw-fonts.bright-tc
- lxgw-fonts.fusionkai
- lxgw-fonts.fusionkai-jp
- lxgw-fonts.fusionkai-tc
- lxgw-fonts.marker-gothic
- lxgw-fonts.neoxihei
- lxgw-fonts.neoxihei-code
- lxgw-fonts.neoxihei-plus
- lxgw-fonts.neoxihei-screen
- lxgw-fonts.neoxihei-screen-full
- lxgw-fonts.neozhisong
- lxgw-fonts.neozhisong-plus
- lxgw-fonts.neozhisong-screen
- lxgw-fonts.neozhisong-screen-full
- lxgw-fonts.pengli-wenkai
- lxgw-fonts.wenkai
- lxgw-fonts.wenkai-full
- lxgw-fonts.wenkai-gb
- lxgw-fonts.wenkai-gb-full
- lxgw-fonts.wenkai-gb-light
- lxgw-fonts.wenkai-gb-lite
- lxgw-fonts.wenkai-gb-lite-full
- lxgw-fonts.wenkai-gb-lite-light
- lxgw-fonts.wenkai-gb-lite-medium
- lxgw-fonts.wenkai-gb-medium
- lxgw-fonts.wenkai-gb-screen
- lxgw-fonts.wenkai-kr
- lxgw-fonts.wenkai-kr-full
- lxgw-fonts.wenkai-kr-light
- lxgw-fonts.wenkai-kr-medium
- lxgw-fonts.wenkai-light
- lxgw-fonts.wenkai-lite
- lxgw-fonts.wenkai-lite-full
- lxgw-fonts.wenkai-lite-light
- lxgw-fonts.wenkai-lite-medium
- lxgw-fonts.wenkai-medium
- lxgw-fonts.wenkai-mono
- lxgw-fonts.wenkai-mono-gb
- lxgw-fonts.wenkai-mono-gb-light
- lxgw-fonts.wenkai-mono-gb-lite
- lxgw-fonts.wenkai-mono-gb-lite-light
- lxgw-fonts.wenkai-mono-gb-lite-medium
- lxgw-fonts.wenkai-mono-gb-medium
- lxgw-fonts.wenkai-mono-gb-screen
- lxgw-fonts.wenkai-mono-kr
- lxgw-fonts.wenkai-mono-kr-light
- lxgw-fonts.wenkai-mono-kr-medium
- lxgw-fonts.wenkai-mono-light
- lxgw-fonts.wenkai-mono-lite
- lxgw-fonts.wenkai-mono-lite-light
- lxgw-fonts.wenkai-mono-lite-medium
- lxgw-fonts.wenkai-mono-medium
- lxgw-fonts.wenkai-mono-screen
- lxgw-fonts.wenkai-mono-tc
- lxgw-fonts.wenkai-mono-tc-light
- lxgw-fonts.wenkai-mono-tc-medium
- lxgw-fonts.wenkai-screen
- lxgw-fonts.wenkai-tc
- lxgw-fonts.wenkai-tc-full
- lxgw-fonts.wenkai-tc-light
- lxgw-fonts.wenkai-tc-medium
- lxgw-fonts.xiaolai
- lxgw-fonts.xiaolai-mono
- lxgw-fonts.xihei-classic
- lxgw-fonts.xihei-modern
- lxgw-fonts.yozai
- lxgw-fonts.yozai-Medium
- lxgw-fonts.yozai-light
- lxgw-fonts.zhenkai-gb
- lxgw-fonts.zhenkai-gbk
- lxgw-fonts.zhenkai-slab-gb
- lxgw-fonts.zhisong-classic
- lxgw-fonts.zhisong-modern

---

~~I find a typo ‘yozai-Medium’, i will fix it tomorrow.~~ fixed
