From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: allow overriding extra R and Python packages
Date: Sun, 22 Jan 2023 16:27:38 +0000
Message-ID: <211941.c1399536332@nixpkgs.nixlore.dev>
In-Reply-To: <211941@nixpkgs.nixlore.dev>
References: <211941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211941#issuecomment-1399536332
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have an idea why the command `nixpkgs-review pr 211941` seems to need 8 GB of memory? 

```
[nix-shell:~/.cache/nixpkgs-review/pr-211941-2]$ quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.2.313
      Path: /nix/store/kavcxwa1pbnsd3f1hi0nvljja825m1hm-quarto-1.2.313/bin

[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.10.9
      Path: /nix/store/56xf1f5vnw6mfc8b57hib23dwsifj6z0-python3-3.10.9-env/bin/python3.10
      Jupyter: 5.1.1
      Kernels: python3

(|) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

[✓] Checking R installation...........OK
      Version: 4.2.2
      Path: /nix/store/q1g6ywsgzllhmm65cqvdsidbmiaawg3z-R-4.2.2/lib/R
      LibPaths:
        - /home/goetz/R/x86_64-pc-linux-gnu-library/4.2
        - /nix/store/fn7p8nn7cvvqy386rfd4s5nad32i9jpb-r-boot-1.3-28.1/library
        - /nix/store/b8gfgrjxmm8847pqc5g7y8yff0afv31n-r-class-7.3-20/library
        - /nix/store/3p3r1z2pfabk4jdjp0zzzhhzyara4l52-r-MASS-7.3-58.1/library
        - /nix/store/b1xviywm3h12gq26jz8z6hg9rq5kccrf-r-cluster-2.1.4/library
        - /nix/store/anx23s3s489wafd1jhn96n1ywk0sl3fj-r-codetools-0.2-18/library
        - /nix/store/asq8jva5nff8phjxszqjy119fgkcfi50-r-foreign-0.8-84/library
        - /nix/store/8q9jgr9s1ypfkhblsxlf9g3fmqv9kg2h-r-KernSmooth-2.23-20/library
        - /nix/store/7n0zddl78qz5961vc55c0bv79qg90mfh-r-lattice-0.20-45/library
        - /nix/store/k8qbf1j5hj2c2s45nw6fxjvyi0vqypi5-r-Matrix-1.5-3/library
        - /nix/store/hl1sanysph60mma0j9ylx2qx22l2p4jd-r-mgcv-1.8-41/library
        - /nix/store/5fad64x2q4qfx5mxmn58qbwiasm16j4v-r-nlme-3.1-160/library
        - /nix/store/q7q90dvhpfsqcq4zjkvlyjarh5w7yma9-r-nnet-7.3-18/library
        - /nix/store/gasann6ma688s3p9g44988rv4y3b1xzq-r-rpart-4.1.19/library
        - /nix/store/bc4dfz665n03qfjw0gzjnhbqzgg6xbgl-r-spatial-7.3-15/library
        - /nix/store/l76m7dm5yq2g05lx35r4vx4x5ap89r5l-r-survival-3.4-0/library
        - /nix/store/7cry2pr8xa7dywxllmwyil6zz0m11igz-r-rmarkdown-2.18/library
        - /nix/store/mcis5lb03ziai0q7bs4zbzikm4l2kf2h-r-bslib-0.4.1/library
        - /nix/store/xq2xbxpi3rk6cpjh65krhys0s88z11hr-r-cachem-1.0.6/library
        - /nix/store/av87a4ma2gnp4c91yg19rsqr1vw8lp68-r-fastmap-1.1.0/library
        - /nix/store/p46n3is8fhbx31xki6fv08f9fhy4qavk-r-rlang-1.0.6/library
        - /nix/store/skmbarf6drnk5jf2cw1g2banx37kdyb5-r-htmltools-0.5.4/library
        - /nix/store/k3g8q3zkzhd5h8kj5ganygis74p3p01j-r-base64enc-0.1-3/library
        - /nix/store/kxgnflindrvraxq2db0v9vdiv656x0j0-r-digest-0.6.31/library
        - /nix/store/v81kghbnlwdr4rzcb4ja4y62wbafzplm-r-ellipsis-0.3.2/library
        - /nix/store/x1bcwbvprm2qgsfdavywq461q021gcih-r-jquerylib-0.1.4/library
        - /nix/store/rfiks020li4r59pqkajpzvifglzmchs1-r-jsonlite-1.8.4/library
        - /nix/store/bn12dsj955i9s07303yam095frrywjnq-r-memoise-2.0.1/library
        - /nix/store/hfqwq40s72dlfql7fyj7gs6msgcrp1xs-r-sass-0.4.4/library
        - /nix/store/6ajglc66adx574h1c3idwqwzimkdygal-r-fs-1.5.2/library
        - /nix/store/s5v785n59zy2nj347bya4an74rkk14a9-r-R6-2.5.1/library
        - /nix/store/zflfbp8jmjvx9rilydsdxma254qw5ks0-r-rappdirs-0.3.3/library
        - /nix/store/1656953gg3yi3d78xy3vfh5wzmqhhy21-r-evaluate-0.18/library
        - /nix/store/v6ivbf1j7ffs3r457h7bsggzvxjn9rnq-r-knitr-1.41/library
        - /nix/store/1x41kws8cqrpjr3nssbcr0sdxxsvm09n-r-highr-0.9/library
        - /nix/store/gsvhax7ckczn1gj08rdqxqh65gv2b0sq-r-xfun-0.35/library
        - /nix/store/663h6jbl98gl1rmk5rz8r8q90ibfmr8w-r-stringr-1.5.0/library
        - /nix/store/yfc8nj2i02swdrx07ql38aicv9b0641f-r-cli-3.4.1/library
        - /nix/store/m3mbljfpkiymjyws7vak7k42ws1d5rff-r-glue-1.6.2/library
        - /nix/store/65xgyklmlm9xccqyrj5a4hmmcasybr9l-r-lifecycle-1.0.3/library
        - /nix/store/lqvvr99rmcnp3kbfh6yiysxy6n8nn00g-r-magrittr-2.0.3/library
        - /nix/store/r9xa8p6n3wk9a7iqxz3fs50v2p30yafx-r-stringi-1.7.8/library
        - /nix/store/gh9cfqr4d46j04c0xc4agg3vbv6r523c-r-vctrs-0.5.1/library
        - /nix/store/h8d9cc97jy6g1pvzc4dw9prrd0x5pyrq-r-yaml-2.3.6/library
        - /nix/store/irfspz9spaifg8rnm8awqbss5lc7bgbk-r-tinytex-0.42/library
        - /nix/store/q1g6ywsgzllhmm65cqvdsidbmiaawg3z-R-4.2.2/lib/R/library
      rmarkdown: 2.18

[✓] Checking Knitr engine render......OK


```
