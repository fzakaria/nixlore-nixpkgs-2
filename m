From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Thu, 27 Apr 2023 15:54:49 +0000
Message-ID: <227957.c1525942802@nixpkgs.nixlore.dev>
In-Reply-To: <227957@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#issuecomment-1525942802
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

- [ ] magma-2.7.1.drv (derivation hash: igdn512plqm94yh236d8wl1dqgxl33jf)
  - https://gist.github.com/GaetanLepage/d989c61405eb483f788b8f0f7ca5d608
  --> Builds on master, but not with this change
- [ ] nvidia-thrust-1.16.0.drv (derivation hash: mxlhiz34ljga6a37k4is8ph67dcxlcrm)
  - https://gist.github.com/GaetanLepage/4eb9572952bf3e7622c32494ca8c6a57
  --> Was marked as failed during `nixpkgs-review` but actually builds fine...
- [ ] nvidia_driver-520.61.05.drv (derivation hash: nkzj2a4ql8hljqcq08hddanxi2vbzn4j)
  - https://gist.github.com/GaetanLepage/5dfdcb980b2998a587b8a6afd7621120
- [ ] python3.10-imgaug-0.4.0.drv (derivation hash: yx2mx03hrfp6iksvxa89qm2420sj4gqx)
  - https://gist.github.com/GaetanLepage/f149a2cd18329877168bde02b691fbfe
  --> Marked as broken
- [ ] python3.10-kmapper-2.0.1.drv (derivation hash: mhi3zvk5mplmh42walvbh7xd9fn4i4kc)
  - https://gist.github.com/GaetanLepage/440bbe900872e77fb739461ef39b8814
  --> Also fails to build on master (not marked as broken though)
- [ ] python3.10-persim-0.3.1.drv (derivation hash: 2r367yfwz30609jm41hshkailxmlh1p7)
  - https://gist.github.com/GaetanLepage/210c8e1032bfc2fedc137a3a63e4b202
  --> Also fails to build on master (not marked as broken though)
- [ ] python3.10-scikit-optimize-0.9.0.drv (derivation hash: fda36fm1rsq1ll26wm4n41zlrzj1pxc5)
  - https://gist.github.com/GaetanLepage/6f040e0765810b8b3d9f500bc6aba24d
  --> Also fails to build on master (not marked as broken though)
- [ ] python3.10-theano-1.0.5.drv (derivation hash: mf51sr4yjbmr5n4m4bzfjgwk2m9lfhwj)
  - https://gist.github.com/GaetanLepage/9e66010940fe070cb5303d54b5b62b0a
  --> Also fails to build on master (not marked as broken though)
- [ ] python3.11-theano-1.0.5.drv (derivation hash: d01c3zwkb49mjwdq98ciwiz428mbkbbm)
  - https://gist.github.com/GaetanLepage/d50a1c7cbdcfd8be38005c514c2b6dc7
  --> Also fails to build on master (not marked as broken though)
- [ ] Mathematica_13.2.1_BNDL_LINUX.sh.drv (derivation hash: fl52623rljmy9k0i6gpfz4ya9z885b7x)
  - https://gist.github.com/GaetanLepage/86a9c9772cb8a7384d16eba4079c55f0
- [ ] bazel-build-jaxlib-0.4.4.drv (derivation hash: 58lp2jp76rqh9bbayhbyfqcsy7vds3la)
  - https://gist.github.com/GaetanLepage/fba8b3b0ee0e117f3d5ece13e5c1d004
- [ ] bazel-build-jaxlib-0.4.4.drv (derivation hash: mipvqfhv10x7h3z1vjnkhkvwvzq67p4y)
  - https://gist.github.com/GaetanLepage/d77aff4924f72c9b7cbde202e3f4ff71
- [ ] cuda-samples-11.8.drv (derivation hash: nwdc4qv4n4rnzr2hic8ksygzxq04dh09)
  - https://gist.github.com/GaetanLepage/e88210d6124b416a4df75bcabc56593c
- [ ] python3.10-flax-0.6.5.drv (derivation hash: bj9ijngaq0w8in6gry4ky75zd9yd6xa5)
  - https://gist.github.com/GaetanLepage/9a452f8e2e771b366a1c7bc514c280c0
- [ ] python3.10-pymanopt-2.1.1.drv (derivation hash: 2whm460kn8qzrh5zjvxpmk2flw27ba5l)
  - https://gist.github.com/GaetanLepage/6485c85a71acac670366b9d64d566f0b
- [ ] python3.10-rl-coach-1.0.1.drv (derivation hash: ch99s3wxzj6q3yidqjv7a4h5dxpffb5h)
  - https://gist.github.com/GaetanLepage/367579ac4b5b0bc5b7053a202aa6c3c6
- [ ] python3.10-tensorflow-datasets-4.8.2.drv (derivation hash: rrvm3liy83qn0l18rdg7333jp1pr57my)
  - https://gist.github.com/GaetanLepage/ad90b37e28d9b47911d9eb5cb2204782
- [ ] python3.10-umap-learn-0.5.3.drv (derivation hash: dgx6wc2xdfqlv91jm9al97dz3pqsywmj)
  - https://gist.github.com/GaetanLepage/f8adc8d87c35450ad6e76e36554959fb
- [ ] tensorflow-gpu-2.11.1.drv (derivation hash: nsg1hapkxivbk37233n1q5axgxv0363k)
  - https://gist.github.com/GaetanLepage/f91b7a9aee02125adce10f734de950ce
- [ ] python3.10-distrax-0.1.3.drv (derivation hash: libkr097bdy3nbfb18vi3hv15225r6b1)
  - https://gist.github.com/GaetanLepage/7048cefd2a96da8639fe11d6030cecc0
- [ ] tiny-cuda-nn.drv (derivation hash: bvqz2rwnvmq6df33rxl6h3ng269216rx)
  - https://gist.github.com/GaetanLepage/c256174288b6cba3367a883b156205d7
- [ ] tiny-cuda-nn.drv (derivation hash: c023sl45aalhy4yng1rkgy5jfxl5j7ds)
  - https://gist.github.com/GaetanLepage/32c81278c92e83d272720624f1e2d820
- [ ] truecrack-3.6.drv (derivation hash: 5ajyd2cy85ilwq2pyw7vaf6n84d4d4bz)
  - https://gist.github.com/GaetanLepage/34f62b76a9bd112a1c188b88655261eb
  --> Was marked as failed during `nixpkgs-review` but actually builds fine...
