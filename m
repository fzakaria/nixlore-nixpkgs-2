From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-{wenkai{,-tc,-screen},neoxihei}: remove to be replaced by lxgw-fonts
Date: Sun, 13 Dec 2026 08:23:18 +0000
Message-ID: <471872.c7668896969@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#issuecomment-7668896969
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213082318.5MPVK7m_pX5kQhfi3JdPgofIMCWxzPkV_cgqBCdNqAc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 471872`
Commit: [`e2e0e27af933937374cea6fdabe861441fe9c02d`](https://github.com/NixOS/nixpkgs/commit/e2e0e27af933937374cea6fdabe861441fe9c02d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2e0e27af933937374cea6fdabe861441fe9c02d..pull/471872/head))
Merge: [`505311881f4d6a9e037a0b920d425f8211215e45`](https://github.com/NixOS/nixpkgs/commit/505311881f4d6a9e037a0b920d425f8211215e45)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/49086458237/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6j6kv4n6b1r59q7qa8c8g2pfmhd05y91-lxgw-marker-gothic-1.013 \
  /nix/store/n1qvf3wyis1jrk3xbvabyhj5y3h9h861-lxgw-xiaolai-mono-3.126 \
  /nix/store/iwpfc54f2c8wq4varmcnk3w8xn23a9m2-lxgw-wenkai-gb-lite-1.530 \
  /nix/store/f629a87b55kb5xqrdznxg44rzs2vx8c7-nixpkgs-manual-27.05 \
  /nix/store/3l5pd5zp9yzngwpfz55mdc1br4s8bc4n-lxgw-neozhisong-screen-full-26.11.11 \
  /nix/store/ci9swh3rr2gl1qb7v3ay1dqj9mvqgcqv-lxgw-wenkai-mono-gb-lite-1.530 \
  /nix/store/49nhl5xvj47h6q51zkvyar8387malpfk-lxgw-neozhisong-plus-1.071 \
  /nix/store/irgh8q873iv4v1zbjdykq4jnk9k105pz-lxgw-neoxihei-1.309 \
  /nix/store/b7fhmqirm81a1y7103g0qh4x79ai4xla-lxgw-wenkai-mono-kr-medium-0.902 \
  /nix/store/8nl007xdz2k84zgd7nxsjgrxgbx0zx3k-lxgw-neoxihei-screen-full-26.11.11 \
  /nix/store/vgdc52yzyygvqw5b50yqi65l4hms9cs9-lxgw-xihei-modern-1.003 \
  /nix/store/7a2fn8kgh8sivcjirws8xkcxv3xqnncy-lxgw-975hei-medium-26.06.20 \
  /nix/store/0agrn8b945zg9f2ss06xpd0rnjd42ib1-lxgw-wenkai-tc-light-1.530 \
  /nix/store/s9pbr932hrv5vkpng3ljyg8bjnhlcr1g-lxgw-pengli-wenkai-1.034 \
  /nix/store/m88myaxp8gjjn7ds68g0a69m77fyg4z2-lxgw-wenkai-gb-full-1.530 \
  /nix/store/mf3p4waqwi96c0fpfqprg4i4ndk7n0cl-lxgw-975yuan-bold-26.07.26 \
  /nix/store/gz89zc49h38x33fxiwvj13v0h0q5fncb-lxgw-wenkai-light-1.530 \
  /nix/store/ypahzw3349hs8fr5pdcabyrdyhwh5nr6-lxgw-wenkai-mono-tc-light-1.530 \
  /nix/store/8rzxh7inhzxag3vgyx4sj70204k0ghcs-lxgw-xihei-code-26.11.10 \
  /nix/store/i89qv4arw4hrmdh0dw7a5qslh4ashhl1-lxgw-wenkai-mono-tc-medium-1.530 \
  /nix/store/4lncfqj0rxiq5c609dml94ghmzlbi31l-lxgw-wenkai-lite-1.530 \
  /nix/store/li503xjp5icxaq0j28jjlnzdm6yahp4z-lxgw-bright-code-nf-gb-26.10.22 \
  /nix/store/93jamp0xblmi6kh7cqh0wafynm7p7vcy-lxgw-975hei-light-26.06.20 \
  /nix/store/widmjqn62pw32jif3157d6h61ivplzd1-lxgw-wenkai-lite-medium-1.530 \
  /nix/store/8rar4w0yxirm4v53r5v6jczynn3hs21g-lxgw-wenkai-gb-light-1.530 \
  /nix/store/dpciq24swgc4qb667fmh3qcvwlaipfrq-lxgw-wenkai-tc-full-1.530 \
  /nix/store/244wcz7xr4li9l7ah2xlqgk6pwyb33as-lxgw-wenkai-kr-light-0.902 \
  /nix/store/1m82skk8zihmmhg6sh2r4bx5xih74bca-lxgw-neozhisong-screen-26.11.11 \
  /nix/store/iqc8mw43qf4kl40cpl753737n9pgj097-lxgw-wenkai-kr-medium-0.902 \
  /nix/store/lkhpykd1mp7fphlqxv7dq2lhjydcwnhc-lxgw-xiaolai-3.126 \
  /nix/store/j6dd5g126hzk0x9ibik68pqx9rixjj45-lxgw-wenkai-mono-gb-screen-1.530 \
  /nix/store/4cxwn6acc2n3yf2amkrc5vdgfcl7v34x-lxgw-wenkai-mono-lite-1.530 \
  /nix/store/af9r370mvnv1ync4awxldgm4p6bzpq3j-lxgw-bright-tc-26.10.22 \
  /nix/store/pwsq8a2c2bd3rgy5xw1dp6k8jjw1sgpl-lxgw-marker-gothic-kr-1.002 \
  /nix/store/s3jklylpg50qslnqd11p9vhmb8dc6nfi-lxgw-wenkai-mono-kr-light-0.902 \
  /nix/store/fjwkn11wqk8hwgyq51wx0cq6ivr6b7z9-lxgw-wenkai-mono-lite-light-1.530 \
  /nix/store/r10h60air0gnkagxx03w3ns5hdddy8hs-lxgw-wenkai-screen-1.530 \
  /nix/store/50a36wjm8i6s9c8da5la3iw4lmr6di6c-lxgw-bright-code-gb-26.10.22 \
  /nix/store/0l2rw4v39i2hykk6rqjg2xs576jgg06i-lxgw-wenkai-gb-lite-medium-1.530 \
  /nix/store/0xbcgahzw4qz64789x6zylfvdn3bma7p-lxgw-wenkai-gb-lite-light-1.530 \
  /nix/store/0598phl550fjfakbk8zppzki8pf5d3p7-lxgw-bright-26.10.22 \
  /nix/store/rdkzm5ii54m5yhffqawqqwzxc1lfqk9a-lxgw-wenkai-mono-light-1.530 \
  /nix/store/aj7schv701zha5zbk4kbkphi4sa9d57a-lxgw-yozai-0.868 \
  /nix/store/rgd924a7nz9b45vdcgcnqpi33spkbq6r-lxgw-seal-0.001-alpha.10.8 \
  /nix/store/9wrn2y62lv9a4p5j4r65v9il5irdxp2g-lxgw-zhisong-modern-1.003 \
  /nix/store/fsg42y3sbd6jvwb2xmxrpymmhmvdvaj4-lxgw-neoxihei-code-26.11.10 \
  /nix/store/dqddd3d076w640f3v1cc2fb0h3irrp14-lxgw-wenkai-mono-lite-medium-1.530 \
  /nix/store/f58g1zvaqqwz00rf0g7mynszjhl3s25z-lxgw-wenkai-mono-gb-lite-light-1.530 \
  /nix/store/3v9ivy851id3iay2p96wq1zjh29k551d-lxgw-wenkai-kr-full-0.902 \
  /nix/store/k0j44mczqb7mndk9bhq4rzj5ba3252sc-lxgw-wenkai-mono-gb-medium-1.530 \
  /nix/store/mm5jm976p164411b1c92gnzn48n425i1-lxgw-zhenkai-0.828 \
  /nix/store/ams5vhssqdwg9p7cj7jakv8y2jzr8cfj-lxgw-wenkai-lite-full-1.530 \
  /nix/store/5la0nb9kvxm6i5jfgjnhqm8x2kyw3a7x-lxgw-wenkai-mono-screen-1.530 \
  /nix/store/vw9khqmlszwilyjp9zjswzlxyd5fv0hy-lxgw-wenkai-lite-light-1.530 \
  /nix/store/gcsdw2qn3b8bbl0q0iar8q9hsxz7301y-lxgw-bright-code-tc-26.10.22 \
  /nix/store/r862xf08x9kl5kx9h2hmhf003svzxz85-lxgw-neoxihei-plus-1.309 \
  /nix/store/ag18ry1i2cwqlkw6lz2p2yhdawchsc65-lxgw-bright-gb-26.10.22 \
  /nix/store/8vrz5qn6jsrmczv4pawsw0psaavszvyk-lxgw-wenkai-mono-gb-light-1.530 \
  /nix/store/dp6n0gc2fxd0ddk32qvxdbzgy1wj4jby-lxgw-neozhisong-1.071 \
  /nix/store/y3lpm5ynkf468fvf0kwnpww5mp1bznr2-lxgw-wenkai-mono-kr-0.902 \
  /nix/store/7v1x5vby8mfy8iz18am6313kj4xx6f0g-lxgw-wenkai-tc-medium-1.530 \
  /nix/store/yz3ans6x0w7bprx9y53dhmqvbp6k8cxk-lxgw-975yuan-26.07.26 \
  /nix/store/8rbjgp2xm5xn39wk65dm73pgiq9v4xv5-lxgw-975hei-bold-26.06.20 \
  /nix/store/msxid8fszqk0nd695psfj4j3a160b0mn-lxgw-wenkai-mono-gb-1.530 \
  /nix/store/xfggz0p9i4kaxpc0qck5ln6sz0xiv4my-lxgw-wenkai-gb-lite-full-1.530 \
  /nix/store/5yw0ax4hfld6m4g3yzymymh4wf479v1x-lxgw-xihei-classic-1.003 \
  /nix/store/cvri3hlsis3ms47g5b9gyla4vg8phbbb-lxgw-wenkai-mono-medium-1.530 \
  /nix/store/8gzwi21jncwy6vlx5lqbkg5gj6vkkmsg-lxgw-wenkai-medium-1.530 \
  /nix/store/wg0b8cvxj9ks28n08hsyv975zrpffw7d-lxgw-wenkai-mono-tc-1.530 \
  /nix/store/8wlpmgxvv0bb1kyigr3iydxbas3kgz54-lxgw-bright-code-nf-26.10.22 \
  /nix/store/cd6rdgqa6ilhc1nszsxz1b0r702rh2r8-lxgw-wenkai-1.530 \
  /nix/store/7l4c5rakf6w4i6y2s8bmlnqwymmh545j-lxgw-wenkai-gb-1.530 \
  /nix/store/1qqxhgi992rjd8547i0c5v4kwks91nxi-lxgw-zhisong-classic-1.003 \
  /nix/store/va6cghwmximchv2d3ji7ljx8nzvrjlfa-lxgw-wenkai-gb-medium-1.530 \
  /nix/store/wmvqdnmz9w2rb6bamz455spwqw54c1s3-lxgw-yozai-light-0.868 \
  /nix/store/h2hjc36i5ls6df9307gvq8xqgi3axr9f-lxgw-wenkai-full-1.530 \
  /nix/store/04sv5cv1rm1n2nv2q03w84icf7nk1d6x-lxgw-wenkai-mono-gb-lite-medium-1.530 \
  /nix/store/654vmfwkqnwic5c0vb3lyq02z3agplz6-lxgw-wenkai-tc-1.530 \
  /nix/store/ljambpff1lriizsb12s59pdadz46hwm2-lxgw-975yuan-medium-26.07.26 \
  /nix/store/vq4rjh0sbzgg55kriljgcgqx7h3dsrg9-lxgw-yozai-medium-0.868 \
  /nix/store/d9xw4a0j1ayxrrfg5g9lrh5bsk8b73mg-lxgw-bright-code-26.10.22 \
  /nix/store/izl2fxh5y5f0dg9xnldsw10xxd79fa0z-lxgw-wenkai-gb-screen-1.530 \
  /nix/store/nd2a90a9a5iwgfpxz93ijwk1922dxqfi-lxgw-975hei-thin-26.06.20 \
  /nix/store/x32swjrxhqx37k2dx20nbj3mcncnfjg3-lxgw-neoxihei-screen-26.11.11 \
  /nix/store/fnghlzs6n18fd96apb5axiqsw80wgi5b-lxgw-975hei-26.06.20 \
  /nix/store/4p9rrivdpi82d9kiaq75050k5l9fbgsi-lxgw-bright-code-nf-tc-26.10.22 \
  /nix/store/41d0gwv9dm2bfpqqxlmrfwzhwfxl4575-lxgw-wenkai-kr-0.902 \
  /nix/store/965i6wwkhq85h7n5gh8m0fjilagj4isa-lxgw-wenkai-mono-1.530
```
---
### `x86_64-linux`
:fast_forward: 4 packages present in ofBorgs evaluation, but not found in the checkout:

- lxgw-neoxihei
- lxgw-wenkai
- lxgw-wenkai-screen
- lxgw-wenkai-tc
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 88 packages built:

- lxgw-fonts._975hei
- lxgw-fonts._975hei-bold
- lxgw-fonts._975hei-light
- lxgw-fonts._975hei-medium
- lxgw-fonts._975hei-thin
- lxgw-fonts._975yuan
- lxgw-fonts._975yuan-bold
- lxgw-fonts._975yuan-medium
- lxgw-fonts.bright-code
- lxgw-fonts.bright-code-nf
- lxgw-fonts.bright-code-nf-gb
- lxgw-fonts.bright-code-nf-tc
- lxgw-fonts.bright-code-tc
- lxgw-fonts.bright-gb
- lxgw-fonts.bright-tc
- lxgw-fonts.marker-gothic
- lxgw-fonts.marker-gothic-kr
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
- lxgw-fonts.seal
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
- lxgw-fonts.xihei-code
- lxgw-fonts.xihei-modern
- lxgw-fonts.yozai
- lxgw-fonts.yozai-light
- lxgw-fonts.yozai-medium
- lxgw-fonts.zhenkai
- lxgw-fonts.zhisong-classic
- lxgw-fonts.zhisong-modern
- nixpkgs-manual
- lxgw-fonts.bright
- lxgw-fonts.bright-code-gb
