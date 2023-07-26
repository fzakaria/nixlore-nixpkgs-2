From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 26 Jul 2023 03:26:49 +0000
Message-ID: <240498.c1650920966@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1650920966
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

- [x] nsight_systems-2022.4.2.1.drv (derivation hash: ij0s879hg2pkhnw6lnlkf9fji63akva6)
  - https://gist.github.com/ConnorBaker/262867b5f401e38b333d46e2d340a2f2
  - Fixed by reverting change which made `autoPatchelfIgnoreMissingDeps` more specific -- the package is effectively broken, setting `autoPatchelfIgnoreMissingDeps = true;` just glosses over the problem
- [x] Mathematica_13.3.0_BNDL_LINUX.sh.drv (derivation hash: c1i2vddgkkajjwqc574gvcvhv2qi3bbd)
  - https://gist.github.com/ConnorBaker/ea29cec2e5bc34aafb6971062070fa35
  - Not in the store, expected
- [x] TensorRT-8.5.1.7.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: z0p5rhrilvalqkz2n0qda5zgrzqq12va)
  - https://gist.github.com/ConnorBaker/221af16d6add17a5f599c0aa3be9eadf
  - Not in the store, expected
- [x] TensorRT-8.5.2.2.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: kafa8qrrfp0fq4p93wpzb7fxn31l72ms)
  - https://gist.github.com/ConnorBaker/217a2465dab6cf9a574a509187343752
  - Not in the store, expected
- [x] TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: sdayyl861icp0wd777y5j7chnr1f2vhs)
  - https://gist.github.com/ConnorBaker/0223715559aad40835e0ba9df63613be
  - Not in the store, expected
- [x] TensorRT-8.6.0.12.Linux.x86_64-gnu.cuda-11.8.tar.gz.drv (derivation hash: j5b3vqwfq2ydzbgllrkpqh5d9njrzhmk)
  - https://gist.github.com/ConnorBaker/24c225933d37b23073c5e10750f9e429
  - Not in the store, expected
- [x] cudatoolkit-10.1.243.drv (derivation hash: qgp4j5jss45m6iyrq96530awgq7dgqpr)
  - https://gist.github.com/ConnorBaker/50d24683d536b6cde3f70f8d2513b9ba
  - Able to reproduce on master; unrelated
- [x] cudatoolkit-10.2.89.drv (derivation hash: lyg5xh9j43jrjh023qyikqglq7vmqpwl)
  - https://gist.github.com/ConnorBaker/c6444e5ad67414f6aecd302ede265123
  - Able to reproduce on master; unrelated
- [x] python3.10-xformers-0.0.20.drv (derivation hash: hkfisbjxanj6zjiw8a760lk5if4b1zq6)
  - https://gist.github.com/ConnorBaker/ca624c70f87a1dc8d2134383bf10915c
  - Able to reproduce on master; unrelated
- [ ] python3.11-torch-2.0.1.drv (derivation hash: 9mbvpsss4brhl88jr78j5hp1gif86lvm)
  - https://gist.github.com/ConnorBaker/b6642d2bb3f123a79375753dddb72f7f
- [x] python3.11-xformers-0.0.20.drv (derivation hash: zggwqbf2p6qzfpn7n606pxfzs6xl47gs)
  - https://gist.github.com/ConnorBaker/82c806738d0961a27c72b9245934a0e0
  - Able to reproduce on master; unrelated
- [ ] tensorflow-gpu-2.11.1.drv (derivation hash: jlzvq17q3wg8lmpbv93dy6wh0hnmmr6s)
  - https://gist.github.com/ConnorBaker/ef89c6c3fd1f0de1c8a6f2024775ab23
