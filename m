From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.1.251 -> 1.2.269
Date: Thu, 17 Nov 2022 14:14:44 +0000
Message-ID: <201551.c1318701571@nixpkgs.nixlore.dev>
In-Reply-To: <201551@nixpkgs.nixlore.dev>
References: <201551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201551#issuecomment-1318701571
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201551` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- quarto
```
[nix-shell:~/.cache/nixpkgs-review/pr-201551-1]$ quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.2.269
      Path: /nix/store/33p14m13hka0996i2wrld2ry1prkk4r5-quarto-1.2.269/bin

[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.10.8
      Path: /nix/store/mmn8vzavwf2lqkv64npnq260rxxp3m2z-python3-3.10.8-env/bin/python3.10
      Jupyter: 4.11.2
      Kernels: python3

(|) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

[✓] Checking R installation...........OK
      Version: 4.2.1
      Path: /nix/store/608j5mj1kspz4sx4k0fs10g6bhnjd9l1-R-4.2.1/lib/R
      LibPaths:
        - /home/goetz/R/x86_64-pc-linux-gnu-library/4.2
        - /nix/store/qc0ys21c2752jk11bcxga1xjh3r15f9k-r-boot-1.3-28/library
        - /nix/store/275zri7a7bcz1a0za7gmx0ydifzpxp7g-r-class-7.3-20/library
        - /nix/store/4xk2548knn08xkcpaib32b594prjcb3w-r-MASS-7.3-58.1/library
        - /nix/store/99qfwcrpwqdb5966gdpn7skzaxr2yzji-r-cluster-2.1.4/library
        - /nix/store/a6hi8m95j0innp6vsppn1v4y9bvrpx5r-r-codetools-0.2-18/library
        - /nix/store/7i243adddj8ii9lyiz2hc35i6d1f7n4s-r-foreign-0.8-83/library
        - /nix/store/iphxswf8h7sl8m47lfb0krfgycmn9b3h-r-KernSmooth-2.23-20/library
        - /nix/store/ikwpsp4zdx9wd5y2f32rggngakdprk6b-r-lattice-0.20-45/library
        - /nix/store/3vamd2la117yjzwzvbc9zi68hgk5zfzn-r-Matrix-1.5-1/library
        - /nix/store/wcmhapfbrzgr8bj3jab1wrf1lqr7iijn-r-mgcv-1.8-41/library
        - /nix/store/4b6n0p4qqk6hiix0h3misrjnvgl46fm2-r-nlme-3.1-160/library
        - /nix/store/dc80lplfqvzl48b75gq60x958y4rw87r-r-nnet-7.3-18/library
        - /nix/store/q5sx4vav2alrdm1wrxf0ha5gmk1w8i00-r-rpart-4.1.19/library
        - /nix/store/m7pjwa7rbmn9j231i4sr18ihxkqa0fjk-r-spatial-7.3-15/library
        - /nix/store/7z0ng9ha64hai1ghili4vpd1hfrmr2s9-r-survival-3.4-0/library
        - /nix/store/4pksv38qrci52gia899aj4xdr6i184m7-r-rmarkdown-2.17/library
        - /nix/store/mblmapbn1brpckc204g451b8r6lcvk42-r-bslib-0.4.0/library
        - /nix/store/i7dx9x68x7k9d6522i8amz622bg59ym1-r-cachem-1.0.6/library
        - /nix/store/qh9mrrzw8aqp141jp6fd27mm8wgwhx5y-r-fastmap-1.1.0/library
        - /nix/store/62g9lpnijzcdp29azcc6bzyav68jijnr-r-rlang-1.0.6/library
        - /nix/store/vk284sffcjhy3m6ky6m9by5vnw33xybl-r-htmltools-0.5.3/library
        - /nix/store/f22pf7bq5c0pnlv767jmzs8kqm6kg9jn-r-base64enc-0.1-3/library
        - /nix/store/nyg6qxq1azz0yg3a1r68jxb6abcsmb15-r-digest-0.6.30/library
        - /nix/store/2098j2qzwi0f68vs7g7n2sag1397wnyp-r-jquerylib-0.1.4/library
        - /nix/store/ajjpk816011yainyyyl0czys2f3l7z5c-r-jsonlite-1.8.3/library
        - /nix/store/glicz1bkqmch1f638h7rrvmi72h02g92-r-memoise-2.0.1/library
        - /nix/store/cizdhz6r27sbq791zhp58ii4vqrh4w2q-r-sass-0.4.2/library
        - /nix/store/sb13d9kihsm1cza4h6xdbgxzwjwx74vh-r-fs-1.5.2/library
        - /nix/store/aawi0whfwwkdn1hajajibls70dzp79vv-r-R6-2.5.1/library
        - /nix/store/ynwb9x763g3snx2x0231lmwyg4rc20il-r-rappdirs-0.3.3/library
        - /nix/store/7pjgf43x9yh859vb9cpwd43w5l1sc2z9-r-evaluate-0.17/library
        - /nix/store/brj1c8yqyhg6qva2rcc01r9b06dazssc-r-knitr-1.40/library
        - /nix/store/psp6yqhvxxz9r472aayh5xia35hy3wci-r-highr-0.9/library
        - /nix/store/af5syg3s9pq0ppl4712v42jp3pmfgn0g-r-xfun-0.34/library
        - /nix/store/0vj0v8bnk65fb0fvgg9nz1y2ddyx913f-r-stringr-1.4.1/library
        - /nix/store/2bkffhigy6512p7028dck8hhlw34pqr0-r-glue-1.6.2/library
        - /nix/store/11srqpk00lmmqqlqajdlqfvp4lrwj4p5-r-magrittr-2.0.3/library
        - /nix/store/nqh83ghhzjbb5pgas2lcynli7rgqnsqx-r-stringi-1.7.8/library
        - /nix/store/18fa5hgsl441s4b7s176s8fcild89c1z-r-yaml-2.3.6/library
        - /nix/store/a7ixxg54sdk6icpi3wz6yqlz5cfvzbcz-r-tinytex-0.42/library
        - /nix/store/608j5mj1kspz4sx4k0fs10g6bhnjd9l1-R-4.2.1/lib/R/library
      rmarkdown: 2.17

[✓] Checking Knitr engine render......OK
```
