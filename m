From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Wed, 14 Sep 2022 23:55:06 +0000
Message-ID: <186697.c1247413149@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1247413149
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, the host support of jupyter is working. Can someone verify it?

```
└─> quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.1.189
      Path: /nix/store/vmy88vi28vs0a36253fmzji3f76b8jvw-quarto-1.1.189/bin

[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.10.6
      Path: /nix/store/p16b1pcmd89dyj2agnx590z36wpvrh7s-python3-3.10.6-env/bin/python3.10
      Jupyter: 4.9.2
      Kernels: julia-1.8, python3

(|) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

(/) Checking R installation...........During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C"
2: Setting LC_COLLATE failed, using "C"
3: Setting LC_TIME failed, using "C"
4: Setting LC_MESSAGES failed, using "C"
5: Setting LC_MONETARY failed, using "C"
6: Setting LC_PAPER failed, using "C"
7: Setting LC_MEASUREMENT failed, using "C"
[✓] Checking R installation...........OK
      Version: 4.2.1
      Path: /nix/store/ldiyizwdx2pprslnhzvzmj82j43ivxdg-R-4.2.1/lib/R
      LibPaths:
        - /home/leon/R/x86_64-pc-linux-gnu-library/4.2
        - /nix/store/0gy38xvah091jqzrhhr8s20da13gdpb7-r-boot-1.3-28/library
        - /nix/store/hq2h4y8k9iwr0ahfidld3jz9gw6gimxv-r-class-7.3-20/library
        - /nix/store/fzmi4q03qijaijqiinyghxwzppvlfsnv-r-MASS-7.3-58.1/library
        - /nix/store/2zvqjwvw7bxlzjy7zwa26hj00p2bzn94-r-cluster-2.1.3/library
        - /nix/store/h7kdhda5hnl4mpaysqwfwa3kvjvwmhnc-r-codetools-0.2-18/library
        - /nix/store/szkblk0krm2dfg4ggm8r2a1h52khxmkl-r-foreign-0.8-82/library
        - /nix/store/x7j5va3f179f2vi5r4cmmfkyr414sdy9-r-KernSmooth-2.23-20/library
        - /nix/store/55r3ymvyazffwfp4yl220w86d0bcnrwi-r-lattice-0.20-45/library
        - /nix/store/hfaqzqv06cg4sg317n4n7mk8n2gwh2zq-r-Matrix-1.4-1/library
        - /nix/store/rxl407a8q6vxv9qcc54z68xxn31xv0c5-r-mgcv-1.8-40/library
        - /nix/store/fkgbhmw4wzw7nc3da78dw3fx1qq0i71s-r-nlme-3.1-159/library
        - /nix/store/naa9sm98k37yaxrpdq8hxmlmb7zlmzrh-r-nnet-7.3-17/library
        - /nix/store/4gxcdwcmjp3lygy2cbzhzsd63kxm9kbi-r-rpart-4.1.16/library
        - /nix/store/wvp94kk1697yrfqvmiz424rylinnnlhc-r-spatial-7.3-15/library
        - /nix/store/g755wi8w1z6p805gqd03vb3gkgimwp31-r-survival-3.4-0/library
        - /nix/store/lncvkfqn3h4c81h9fwdwbk3pimfkjl4y-r-rmarkdown-2.14/library
        - /nix/store/vf975632vp4rjr2ccsjdwbi2jnpr8wbn-r-bslib-0.4.0/library
        - /nix/store/1hrg15x0d0llizp6mb69yszq5mh3j5qk-r-cachem-1.0.6/library
        - /nix/store/7km7v41x12d4mldgbcgi16fk9r3v1kkg-r-fastmap-1.1.0/library
        - /nix/store/m6x7jv795ra3hg1sqzk2d1qn7435x733-r-rlang-1.0.4/library
        - /nix/store/3ina27p3f60czdprimyjz3mlb0b8p1jz-r-htmltools-0.5.3/library
        - /nix/store/28yhmc0cn6q77jl3i70f2g7884j1aqi5-r-base64enc-0.1-3/library
        - /nix/store/g94zpjgghf57pgrfjrwlb0dl5xk62k8i-r-digest-0.6.29/library
        - /nix/store/3c172sx9d93351qxdhk6hgyy1r75023g-r-jquerylib-0.1.4/library
        - /nix/store/ba2ifcfd7vvs0j78g4g9pm4bh3p98mrb-r-jsonlite-1.8.0/library
        - /nix/store/ag38zzjhhr3px5jwhh88h7lmbsnsdnd4-r-memoise-2.0.1/library
        - /nix/store/n0ijgk1pxyas2i40a1655w8m9i2jr1dx-r-sass-0.4.2/library
        - /nix/store/nbjlp2v80g2fbzhpg4m1kik1yhaca8rk-r-fs-1.5.2/library
        - /nix/store/aq4khl6hlczmms8gxsa6mlm7gjli989w-r-R6-2.5.1/library
        - /nix/store/dp37viq4065277lblln4mvg78j7y636c-r-rappdirs-0.3.3/library
        - /nix/store/111z6760jmz0r6ycls0pv263bn3av3wm-r-evaluate-0.16/library
        - /nix/store/w18s2i4fyhzvh588a0pplghglnw9mfxb-r-knitr-1.39/library
        - /nix/store/k3327a7wg0y80qh9gfyfbrb8qrj2g4ap-r-highr-0.9/library
        - /nix/store/08jwb33lkf3xz6v0h2d6lhjjlrkagvbg-r-xfun-0.32/library
        - /nix/store/cnrjzsrwbw52gy0yg07w4rqm7s23kasl-r-stringr-1.4.0/library
        - /nix/store/lsqmvbf48bhl5fxjgjpp2q54qk4cgi86-r-glue-1.6.2/library
        - /nix/store/i1lmps79s0jrbplkmfln8vv9jb3dyvpi-r-magrittr-2.0.3/library
        - /nix/store/a8yrizm57wbi5j5rh9blzcnn6lfr5r2q-r-stringi-1.7.8/library
        - /nix/store/dic2fksc3wl6gy689vfi21b2dwgkgb8w-r-yaml-2.3.5/library
        - /nix/store/6vkj2rgyglsqc12kl42z6lbqbjpj58bf-r-tinytex-0.40/library
        - /nix/store/ldiyizwdx2pprslnhzvzmj82j43ivxdg-R-4.2.1/lib/R/library
      rmarkdown: 2.14

[✓] Checking Knitr engine render......OK
```

Yep. Works, even if Jupyter isn't specifically installed as a python package, but as a regular nix package.

> Thank you for your help @leonvonrabenmond, @sepiabrown! You help a lot within this PR

Glad I could help ^^
