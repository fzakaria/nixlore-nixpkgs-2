From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: disable failing tests on darwin
Date: Wed, 17 Mar 2021 05:18:38 +0000
Message-ID: <116579.c800801727@nixpkgs.nixlore.dev>
In-Reply-To: <116579@nixpkgs.nixlore.dev>
References: <116579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116579#issuecomment-800801727
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116579` at 8c295d9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  122 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-documents
- hadoop
- ...

  2447 packages skipped due to time constraints:

- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- almonds
- anki
- ...

  20 packages built successfully:

- arpack <https://gist.github.com/da899b525360e47a56f64a998fd2fd2b>
- auditBlasHook
- blas <https://gist.github.com/309216bb9158bf24d406380b1479a1e7>
- csdp <https://gist.github.com/96e5f233beae375b21e529a1b426a829>
- lapack <https://gist.github.com/bc20b2df47a5acbe81df898cfabd06d5>
- liblapack <https://gist.github.com/5c34e193d341cf25684ba4c680b4acc4> (lapack-reference)
- python38Packages.bottleneck <https://gist.github.com/93b6a46989d2871e5df2b985f43254e0>
- python38Packages.brotlipy <https://gist.github.com/b075af86692c73a9e7fbbf30e45f29f9>
- python38Packages.construct <https://gist.github.com/d84fb53b5c88e68f5d3e4187e9e075c4>
- python38Packages.google-auth <https://gist.github.com/97d444c8aff347269c43862bba96eb64>
- python38Packages.httplib2 <https://gist.github.com/ce719010850c41f7464594094b5938d2>
- python38Packages.numexpr <https://gist.github.com/aeee81e3f785e1faf5597fdd86c481b9>
- python38Packages.numpy <https://gist.github.com/b443ee1e4ef7fb9ea5173ee407b5d974>
- python38Packages.oauth2client <https://gist.github.com/5e3b57dbdaf9db411558e1a2d1840532>
- python38Packages.pillow <https://gist.github.com/1fecad083ee85fb9976151ffec50fbce>
- python38Packages.pytest-randomly <https://gist.github.com/c2c0e94f894df596eda30bcfe29895d4>
- python38Packages.reportlab <https://gist.github.com/33a04131a3faabef13803ee6764d4acb>
- qrupdate <https://gist.github.com/1a06e899ac0eb56984bf1d56b5ee86bf>
- suitesparse <https://gist.github.com/9245b6258fcce23591d801784f85bb92> (suitesparse_5_3)
- sundials <https://gist.github.com/0d887dd36e50822909e6dcd547678ddb>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/science/math/liblapack/default.nix:59:3:
```
   |
59 |   meta = with lib; {
   |   ^
```
