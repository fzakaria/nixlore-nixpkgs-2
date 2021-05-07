From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.13 -> 0.3.15
Date: Fri, 07 May 2021 16:20:37 +0000
Message-ID: <122035.c834588973@nixpkgs.nixlore.dev>
In-Reply-To: <122035@nixpkgs.nixlore.dev>
References: <122035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122035#issuecomment-834588973
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122035` at 85445514 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  231 packages marked as broken and skipped:

- bareos
- belle-sip
- blastem
- bonfire
- cassandra_2_1
- cassandra_2_2
- clmagma
- coq_8_5
- coq_8_6
- cura_stable
- ...

  9 packages failed to build:

- arpack <https://gist.github.com/6c90a931fb36119df0b50a11fe081287>
- python38Packages.hickle <https://gist.github.com/378228438f2f91612eb56ed980c7975e>
- python38Packages.monty <https://gist.github.com/e1fced15d2f27f6a69228a17e788621d>
- python38Packages.pytools <https://gist.github.com/10ca72f0cc3841238a097b8bd840a255>
- python38Packages.uncertainties <https://gist.github.com/b854369922b31033cecb4344f6702b15>
- python39Packages.hickle <https://gist.github.com/4c0cdabe5c8adb86c1f4d7b2b3a15a0f>
- python39Packages.monty <https://gist.github.com/210d1b9cf1ed8990c0c7d847537d0dfc>
- python39Packages.pytools <https://gist.github.com/4e0cec776545c874da3dfa78619ef353>
- python39Packages.uncertainties <https://gist.github.com/a9541f982efc49d311628c82d4ec263d>

  2539 packages skipped due to time constraints:

- DisnixWebService
- MACS2
- MIDIVisualizer
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  128 packages built successfully:

- black (python38Packages.black)
- blas
- csdp
- lapack
- openblas (openblasCompat)
- python38Packages.Rtree
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.aioresponses
- python38Packages.arrayqueues
- python38Packages.backports_functools_lru_cache
- python38Packages.bokeh
- python38Packages.boto
- python38Packages.bottleneck
- python38Packages.brotlipy
- python38Packages.cheroot
- python38Packages.colorcet
- python38Packages.colorspacious
- python38Packages.construct
- python38Packages.emcee
- python38Packages.fsspec
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-auth-oauthlib
- python38Packages.h5py
- python38Packages.httpbin
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.imagecodecs-lite
- python38Packages.imageio
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_text
- python38Packages.keras-applications
- python38Packages.lightparam
- python38Packages.matplotlib
- python38Packages.nose-randomly
- python38Packages.numba
- python38Packages.numexpr
- python38Packages.numpy
- python38Packages.oauth2client
- python38Packages.pillow
- python38Packages.poetry
- python38Packages.portend
- python38Packages.pyerfa
- python38Packages.pykdtree
- python38Packages.pyls-black
- python38Packages.pyopengl
- python38Packages.pyrr
- python38Packages.soundfile (python38Packages.pysoundfile)
- python38Packages.pytest-arraydiff
- python38Packages.pytest-black
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.pytest-httpbin
- python38Packages.pytest-mpl
- python38Packages.pytest-randomly
- python38Packages.pytest-vcr
- python38Packages.pywavelets
- python38Packages.qimage2ndarray
- python38Packages.reportlab
- python38Packages.rich
- python38Packages.rtmixer
- python38Packages.shapely
- python38Packages.smart_open
- python38Packages.sounddevice
- python38Packages.spglib
- python38Packages.tables
- python38Packages.tempora
- python38Packages.tifffile
- python38Packages.traits
- python38Packages.vcrpy
- python38Packages.zeep
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.aioresponses
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.bokeh
- python39Packages.bottleneck
- python39Packages.brotlipy
- python39Packages.colorcet
- python39Packages.construct
- python39Packages.emcee
- python39Packages.fsspec
- python39Packages.google-api-core
- python39Packages.google-auth
- python39Packages.google-auth-oauthlib
- python39Packages.h5py
- python39Packages.httpbin
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.imagecodecs-lite
- python39Packages.imageio
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_text
- python39Packages.keras-applications
- python39Packages.matplotlib
- python39Packages.nose-randomly
- python39Packages.numexpr
- python39Packages.numpy
- python39Packages.oauth2client
- python39Packages.pillow
- python39Packages.poetry
- python39Packages.portend
- python39Packages.pyerfa
- python39Packages.pykdtree
- python39Packages.soundfile (python39Packages.pysoundfile)
- python39Packages.pytest-arraydiff
- python39Packages.pytest-black
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.pytest-httpbin
- python39Packages.pytest-mpl
- python39Packages.pytest-randomly
- python39Packages.pytest-vcr
- python39Packages.pywavelets
- python39Packages.reportlab
- python39Packages.rich
- python39Packages.shapely
- python39Packages.spglib
- python39Packages.tables
- python39Packages.tempora
- python39Packages.tifffile
- python39Packages.traits
- python39Packages.vcrpy
- qrupdate

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/science/math/openblas/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, perl, which
  |                                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 122035` at 1c26edbf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  174 packages marked as broken and skipped:

- bareos
- blastem
- bonfire
- cassandra_2_1
- cassandra_2_2
- curaByDagoma
- cura_stable
- displaycal
- dockbarx
- gimpPlugins.exposureBlend
- ...

  2 packages failed to build:

- python38Packages.monty <https://gist.github.com/46061566f5630eea293a3ec8d57d6115>
- python39Packages.monty <https://gist.github.com/c7d605e939b10521da9ead2e02ad8b01>

  2859 packages skipped due to time constraints:

- DisnixWebService
- MACS2
- MIDIVisualizer
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  124 packages built successfully:

- arpack
- auditBlasHook
- black (python38Packages.black)
- blas
- csdp
- lapack
- openblas
- openblasCompat
- python38Packages.Rtree
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.aioresponses
- python38Packages.arrayqueues
- python38Packages.backports_functools_lru_cache
- python38Packages.bokeh
- python38Packages.boto
- python38Packages.bottleneck
- python38Packages.brotlipy
- python38Packages.cheroot
- python38Packages.colorcet
- python38Packages.colorspacious
- python38Packages.construct
- python38Packages.emcee
- python38Packages.fsspec
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-auth-oauthlib
- python38Packages.httpbin
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.imagecodecs-lite
- python38Packages.imageio
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_text
- python38Packages.matplotlib
- python38Packages.nose-randomly
- python38Packages.numba
- python38Packages.numexpr
- python38Packages.numpy
- python38Packages.oauth2client
- python38Packages.pillow
- python38Packages.poetry
- python38Packages.portend
- python38Packages.pybigwig
- python38Packages.pyerfa
- python38Packages.pyopengl
- python38Packages.pyrr
- python38Packages.soundfile (python38Packages.pysoundfile)
- python38Packages.pytest-arraydiff
- python38Packages.pytest-black
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.pytest-httpbin
- python38Packages.pytest-mpl
- python38Packages.pytest-randomly
- python38Packages.pytest-vcr
- python38Packages.pytools
- python38Packages.qimage2ndarray
- python38Packages.reportlab
- python38Packages.rich
- python38Packages.shapely
- python38Packages.smart_open
- python38Packages.sounddevice
- python38Packages.spglib
- python38Packages.tables
- python38Packages.tempora
- python38Packages.tifffile
- python38Packages.traits
- python38Packages.uncertainties
- python38Packages.vcrpy
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.aioresponses
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.bokeh
- python39Packages.bottleneck
- python39Packages.brotlipy
- python39Packages.colorcet
- python39Packages.construct
- python39Packages.emcee
- python39Packages.fsspec
- python39Packages.google-api-core
- python39Packages.google-auth
- python39Packages.google-auth-oauthlib
- python39Packages.httpbin
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.imagecodecs-lite
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_text
- python39Packages.matplotlib
- python39Packages.nose-randomly
- python39Packages.numexpr
- python39Packages.numpy
- python39Packages.oauth2client
- python39Packages.pillow
- python39Packages.poetry
- python39Packages.portend
- python39Packages.pyerfa
- python39Packages.soundfile (python39Packages.pysoundfile)
- python39Packages.pytest-arraydiff
- python39Packages.pytest-black
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.pytest-httpbin
- python39Packages.pytest-mpl
- python39Packages.pytest-randomly
- python39Packages.pytest-vcr
- python39Packages.pytools
- python39Packages.rich
- python39Packages.shapely
- python39Packages.spglib
- python39Packages.tables
- python39Packages.tempora
- python39Packages.tifffile
- python39Packages.traits
- python39Packages.uncertainties
- python39Packages.vcrpy
- qrupdate
- suitesparse (suitesparse_5_3)
- sundials

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
