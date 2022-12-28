From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.269 -> 1.2.280
Date: Wed, 28 Dec 2022 23:12:55 +0000
Message-ID: <207791.c1366975498@nixpkgs.nixlore.dev>
In-Reply-To: <207791@nixpkgs.nixlore.dev>
References: <207791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207791#issuecomment-1366975498
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 207791` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- quarto
```
[nix-shell:~/.cache/nixpkgs-review/pr-207791-2]$ quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.2.280
      Path: /nix/store/qzki8k00wr89fkwslgziv8nngcvls8m7-quarto-1.2.280/bin

[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.10.9
      Path: /nix/store/lvs5x52plsdkszfww1df2sbhbxghybj0-python3-3.10.9-env/bin/python3.10
      Jupyter: 4.11.2
      Kernels: python3

(\) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

[✓] Checking R installation...........OK
      Version: 4.2.2
      Path: /nix/store/5w041v70vl833g9054f4m3rf3g9vwrbk-R-4.2.2/lib/R
      LibPaths:
        - /nix/store/qv3yzd155p392ah93db2zxjylwrmv66b-r-boot-1.3-28.1/library
        - /nix/store/nxclfjjq2kc27gr3nk10bjx0zgkva9bh-r-class-7.3-20/library
        - /nix/store/l0mg473c7nyrmay7098ajgk32ad6yxlg-r-MASS-7.3-58.1/library
        - /nix/store/k0nq1xwi5mxpvnpv0ac23aazbnlalrfn-r-cluster-2.1.4/library
        - /nix/store/cp81v7ay844k9d3iyflrj7w5wgx1xx06-r-codetools-0.2-18/library
        - /nix/store/y5hbyn2mwvr6mw7sp3s1b0z25dpvd98v-r-foreign-0.8-84/library
        - /nix/store/3wz6b63zjz2b14c4ynkx6c4nr33xv3hr-r-KernSmooth-2.23-20/library
        - /nix/store/59vqllms3vhynz5rdr8bsn17yhryplpv-r-lattice-0.20-45/library
        - /nix/store/axiklcvkr0qndc2865a10jw4kqwgsply-r-Matrix-1.5-3/library
        - /nix/store/zn6xmaqhpfjzkg515r9lxwvq64304fxp-r-mgcv-1.8-41/library
        - /nix/store/wcb1816bj0lxc9sf7bn5bcz7xz2lpllh-r-nlme-3.1-160/library
        - /nix/store/4xbl6wd4bpqycwg5ym5qi4hk2pgxgqrd-r-nnet-7.3-18/library
        - /nix/store/hm4c5cbwnvbyzr9vfr6jm0p997ywgikf-r-rpart-4.1.19/library
        - /nix/store/akc20d838bhbgj3abvrjv17xjylpwxv4-r-spatial-7.3-15/library
        - /nix/store/b9czrg5jm0rvbx0x5lijbsmbna3xyziv-r-survival-3.4-0/library
        - /nix/store/0vza5zcq34dlnyhhz1i4fkbzkfd6d5gw-r-rmarkdown-2.18/library
        - /nix/store/kw54yii9krp65ffk5qw8s47ym657fzzv-r-bslib-0.4.1/library
        - /nix/store/yv1xizj6hawgnq75xysmmgap0s7q7sjx-r-cachem-1.0.6/library
        - /nix/store/cldqcjfghmvx76ns7f16adl2cwymcizg-r-fastmap-1.1.0/library
        - /nix/store/hcjnw53bw0njmnb12cfj4xfcmxb9ql84-r-rlang-1.0.6/library
        - /nix/store/rnqx3vr0swwd2ihn8ncvx9d3yzxpc6pw-r-htmltools-0.5.4/library
        - /nix/store/r4miidni67d431h8vvmq827764g4g0d5-r-base64enc-0.1-3/library
        - /nix/store/d6p17yrw5c721mipdnjk1habi5y2h1vy-r-digest-0.6.31/library
        - /nix/store/jb5hsbq10zjbkx4f4xszw2z494mlmqwb-r-ellipsis-0.3.2/library
        - /nix/store/p5mlpnd32p1a7za7wyg0ma59p484p8s2-r-jquerylib-0.1.4/library
        - /nix/store/rkfykrq8dnd8bg7l3d3q25dfybmvklh8-r-jsonlite-1.8.4/library
        - /nix/store/pp7irc3hr8h9f6f525735zpqkyrwidgg-r-memoise-2.0.1/library
        - /nix/store/9abkmqk4bq4dr2g0kkarijani5yxb4ig-r-sass-0.4.4/library
        - /nix/store/j3v01sd5895439xsh5g7nj6k6p10q7j4-r-fs-1.5.2/library
        - /nix/store/d6d3x7ng4vq3psbljs4p4i0zp2pn60ih-r-R6-2.5.1/library
        - /nix/store/ymjk2hdy7i97ff44g5dk45nkw9qwjzqi-r-rappdirs-0.3.3/library
        - /nix/store/8fxrdlzqa23qvnj66b9jsc0kp0vw3hi5-r-evaluate-0.18/library
        - /nix/store/jwq05wpp173yqmiirff3qrgafvqw7vm5-r-knitr-1.41/library
        - /nix/store/m20bldgjxwvh9c8nf1gl1hvkpfncm9gm-r-highr-0.9/library
        - /nix/store/4yfhypp4g3v36ncy7s07l0x4s12zz4a9-r-xfun-0.35/library
        - /nix/store/46a7lgw1gkdaa127mzmvhm7bmx3ha0jp-r-stringr-1.5.0/library
        - /nix/store/n31d9592kgrsk6c6sak27gigg1lqwrzp-r-cli-3.4.1/library
        - /nix/store/di5f6846s7b7jjswaw9jbgyzi8x0cyxk-r-glue-1.6.2/library
        - /nix/store/8xi52xycy837d84iamqb9f2p8n9hr63g-r-lifecycle-1.0.3/library
        - /nix/store/yvalibbgiybrycwfdvrz54bd6in08c2y-r-magrittr-2.0.3/library
        - /nix/store/82w2gpgp5vy5xrv1bc8485vxjpw3anqx-r-stringi-1.7.8/library
        - /nix/store/8j3rzc7vv3m7cl7gvky5prl9k8nlr28h-r-vctrs-0.5.1/library
        - /nix/store/wfqqsw6vqrajwjd9zp3d3bgqsx4xl678-r-yaml-2.3.6/library
        - /nix/store/x5bi1gcrvr8jznx1l0k2pjy1xn3qvlfa-r-tinytex-0.42/library
        - /nix/store/5w041v70vl833g9054f4m3rf3g9vwrbk-R-4.2.2/lib/R/library
      rmarkdown: 2.18

[✓] Checking Knitr engine render......OK
```
