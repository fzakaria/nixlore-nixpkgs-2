From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages: migrate away from ffmpeg_3
Date: Fri, 30 Apr 2021 12:00:04 +0000
Message-ID: <121257.c830044816@nixpkgs.nixlore.dev>
In-Reply-To: <121257@nixpkgs.nixlore.dev>
References: <121257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121257#issuecomment-830044816
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121257` at 0dcc1e62 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.rl-coach
- python39Packages.rl-coach

  17 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/e48ec6bb4a8071108c097dd102e3b347>
- python38Packages.asdf <https://gist.github.com/88775b3a096b796e6151a089ae96657f>
- python38Packages.dask-image <https://gist.github.com/1a02847d01d986c7c271be892e513a71>
- python38Packages.pyregion <https://gist.github.com/b1d1234fee3a815316b7f685eba79981>
- python38Packages.pytest-astropy <https://gist.github.com/77fbf7a632e563081b5dcc9b33c329a2>
- python38Packages.radio_beam <https://gist.github.com/60e30885108bf395cc15417afddf8cf8>
- python38Packages.reproject <https://gist.github.com/30a9eacac411aa058e9096f14b64b31a>
- python38Packages.runway-python <https://gist.github.com/8b176bbda8d170a14dcc72d4ac10c54f>
- python38Packages.sunpy <https://gist.github.com/280088ef9c651d785d51d5ce26ced39d>
- python39Packages.aplpy <https://gist.github.com/419a742ea1f45ee78c3b236b6645800f>
- python39Packages.asdf <https://gist.github.com/1e4af7fa2d21f95fc7695540cd35a6b7>
- python39Packages.dask-image <https://gist.github.com/a3c2923023f08e7b9d032107bf071e0f>
- python39Packages.pyregion <https://gist.github.com/66465e32958d510c8cbf3698c574d55e>
- python39Packages.pytest-astropy <https://gist.github.com/b81f0a4f6ccf6875c650f52c2206d2bb>
- python39Packages.radio_beam <https://gist.github.com/8843d0aaf91cef2a98655b2da2c3fbca>
- python39Packages.reproject <https://gist.github.com/23bd5b0cf9b6590ba1ae268a0e745065>
- python39Packages.runway-python <https://gist.github.com/d079d4cf7d0e084099009d554851275a>

  12 packages skipped due to time constraints:

- python38Packages.caffe
- python38Packages.imgaug
- python38Packages.mask-rcnn
- python38Packages.spectral-cube
- python38Packages.test-tube
- python39Packages.caffe
- python39Packages.imgaug
- python39Packages.mask-rcnn
- python39Packages.moviepy
- python39Packages.spectral-cube
- ...

  25 packages built successfully:

- python38Packages.batchgenerators
- python38Packages.glymur
- python38Packages.handout
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imageio
- python38Packages.imageio-ffmpeg
- python38Packages.moviepy
- python38Packages.pims
- python38Packages.pytest-astropy-header
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.stytra
- python39Packages.batchgenerators
- python39Packages.glymur
- python39Packages.handout
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imageio
- python39Packages.imageio-ffmpeg
- python39Packages.pims
- python39Packages.pytest-astropy-header
- python39Packages.scikitimage
- python39Packages.slicedimage
- tartube

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/imageio-ffmpeg/default.nix:22:5:
```
   |
22 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stytra/default.nix:80:5:
```
   |
80 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/imageio/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121257` at 0dcc1e62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.rl-coach
- python39Packages.caffe
- python39Packages.rl-coach

  17 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/24c5792524a5afce079cc3750a093ae8>
- python38Packages.asdf <https://gist.github.com/2abb37bd1e8ed393f6a8b64ef9decb84>
- python38Packages.dask-image <https://gist.github.com/8f49c37ab4c07602d219532037b17076>
- python38Packages.pyregion <https://gist.github.com/0c847ceab8a5db441032a0d4f2b7bd17>
- python38Packages.pytest-astropy <https://gist.github.com/043c1495ed3f15a07425c4baa446099a>
- python38Packages.radio_beam <https://gist.github.com/4911c813ccf1523be6f2d869c45adbf0>
- python38Packages.reproject <https://gist.github.com/58575cc77b16b17377a8960d9c73b0ce>
- python38Packages.runway-python <https://gist.github.com/cf83f7c994ac35fb98e0018ac0a79e46>
- python38Packages.sunpy <https://gist.github.com/fa3b3b2f9c819f2f606fc5442a28ce95>
- python39Packages.aplpy <https://gist.github.com/ab40d339646682c8311f0268bb9ccc31>
- python39Packages.asdf <https://gist.github.com/697807bb74e66290c33493dec83c1220>
- python39Packages.dask-image <https://gist.github.com/885696e24876c941479edcfd7fea970c>
- python39Packages.pyregion <https://gist.github.com/e19531f13475ac844d8b2c70363a62fe>
- python39Packages.pytest-astropy <https://gist.github.com/ebb705cd0ce3d7985ecfa8a36526a6b5>
- python39Packages.radio_beam <https://gist.github.com/9780757a1a366e69befbeb0d090267c1>
- python39Packages.reproject <https://gist.github.com/dcca4b9d3db44b3fcf25c9d22dc88a99>
- python39Packages.runway-python <https://gist.github.com/616e01cfa2a4c64eb0d746d1539ea0fb>

  10 packages skipped due to time constraints:

- python38Packages.imgaug
- python38Packages.mask-rcnn
- python38Packages.spectral-cube
- python38Packages.test-tube
- python39Packages.imgaug
- python39Packages.mask-rcnn
- python39Packages.moviepy
- python39Packages.spectral-cube
- python39Packages.sunpy
- python39Packages.test-tube

  25 packages built successfully:

- python38Packages.batchgenerators
- python38Packages.glymur
- python38Packages.handout
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imageio
- python38Packages.imageio-ffmpeg
- python38Packages.moviepy
- python38Packages.pims
- python38Packages.pytest-astropy-header
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.stytra
- python39Packages.batchgenerators
- python39Packages.glymur
- python39Packages.handout
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imageio
- python39Packages.imageio-ffmpeg
- python39Packages.pims
- python39Packages.pytest-astropy-header
- python39Packages.scikitimage
- python39Packages.slicedimage
- tartube

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/imageio-ffmpeg/default.nix:22:5:
```
   |
22 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stytra/default.nix:80:5:
```
   |
80 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/imageio/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
