From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Wed, 08 Sep 2021 00:20:42 +0000
Message-ID: <137038.c914722851@nixpkgs.nixlore.dev>
In-Reply-To: <137038@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#issuecomment-914722851
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137038` at 1325c11b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.caffe
- python39Packages.caffe

  40 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/8a3c66d22e8f4aaac9cdd4497f62ff51>
- python38Packages.asdf <https://gist.github.com/129f31d612919e46eafb08f59a3b5bea>
- python38Packages.batchgenerators <https://gist.github.com/ddaf26d0afe5639a6ce4aaab4e8cad52>
- python38Packages.dask-image <https://gist.github.com/29bc29056b8a44ad4b95f57d514baa9c>
- python38Packages.glymur <https://gist.github.com/dca6ef3e709ba61bc713811602734156>
- python38Packages.image-match <https://gist.github.com/5504bab5ba6cb2a5f3c2206dce5389be>
- python38Packages.imagecorruptions <https://gist.github.com/510d5b8a14aab5089ebce0aa7e45892e>
- python38Packages.imgaug <https://gist.github.com/f9fc7e3c484eed82daf56bcbac645ce6>
- python38Packages.mask-rcnn <https://gist.github.com/4c62e9a2fcfde945952ef6bc71deaafe>
- python38Packages.pims <https://gist.github.com/89c49892229fe940abd329662037a77f>
- python38Packages.pyregion <https://gist.github.com/ce4e7af13f2db1f409c2728da3b08112>
- python38Packages.pytest-astropy <https://gist.github.com/cc6b01b22caccad6eceeb39308778169>
- python38Packages.pytest-astropy-header <https://gist.github.com/1351e94d72922c99c83fb558d4dbfd74>
- python38Packages.reproject <https://gist.github.com/7a71fd2e6a29f173c71af9d847d73fb2>
- python38Packages.rl-coach <https://gist.github.com/e6e174d613d5c9e2da5d1efe1079a936>
- python38Packages.scikitimage <https://gist.github.com/53022f7b372336d91371cbbffdc9b7cb>
- python38Packages.slicedimage <https://gist.github.com/b706c93825ecf0526965db64bba2356e>
- python38Packages.spectral-cube <https://gist.github.com/01b8b2e6fe56cfcc689c74a57ba30508>
- python38Packages.stytra <https://gist.github.com/2b8e63e6dedff47cb850b478dbff8d4f>
- python38Packages.sunpy <https://gist.github.com/f2d220b5c73bd335901c222dc40783f6>
- python39Packages.aplpy <https://gist.github.com/733a7f9fc8371387054ed61dfa371360>
- python39Packages.asdf <https://gist.github.com/e583519dd2fd2ea21ddbaafc594aabec>
- python39Packages.batchgenerators <https://gist.github.com/c01ba3a68d8cd2e90c39a0b9f88bc5a7>
- python39Packages.dask-image <https://gist.github.com/fee643d4f8cf25dd769e8f8747bce4dd>
- python39Packages.glymur <https://gist.github.com/3871107ea606ae981d775900d229e5a3>
- python39Packages.image-match <https://gist.github.com/e2a4fdce1813125f9c53916f9b072b0d>
- python39Packages.imagecorruptions <https://gist.github.com/71f29d912fb715175c5c9451203bd2e4>
- python39Packages.imgaug <https://gist.github.com/daae4e80395fe5273957a4c54ea56396>
- python39Packages.mask-rcnn <https://gist.github.com/86133a2190b4fccf2453ab729b6c25ba>
- python39Packages.pims <https://gist.github.com/c82c1d64695e7a5a50fbf740d0923bb0>
- python39Packages.pyregion <https://gist.github.com/25deca6c6f5ec441f201a57fb94902f2>
- python39Packages.pytest-astropy <https://gist.github.com/8f53dd47fb8b4d1311483b81f4f2c8c7>
- python39Packages.pytest-astropy-header <https://gist.github.com/78e4bdb81d0c4c42bafdf4af3c062718>
- python39Packages.reproject <https://gist.github.com/a1f6821909a769af7e4cbfde5ed28833>
- python39Packages.rl-coach <https://gist.github.com/ed2a0590d159fcdafd91e085ba17e8db>
- python39Packages.scikitimage <https://gist.github.com/442349fc65a4d423f77b474360ff1dda>
- python39Packages.slicedimage <https://gist.github.com/1ef70bd2d0a3c6e05d88522a45801622>
- python39Packages.spectral-cube <https://gist.github.com/504720be7171d0ff3f1317c361a816d8>
- python39Packages.stytra <https://gist.github.com/d50a9f621a692b3562edaf2506d4eca5>
- python39Packages.sunpy <https://gist.github.com/f4067a06794dde1dbb728f26aa79bbe3>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137038` at 1325c11b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/5b13c684126d2cb1c8d88a3ae0f46bad>
- python39Packages.rl-coach <https://gist.github.com/351332ff24e35c854ef72655f801d334>

  40 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.dask-image
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.mask-rcnn
- python38Packages.pims
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.reproject
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.spectral-cube
- python38Packages.stytra
- python38Packages.sunpy
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.dask-image
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.mask-rcnn
- python39Packages.pims
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.reproject
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.spectral-cube
- python39Packages.stytra
- python39Packages.sunpy

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
