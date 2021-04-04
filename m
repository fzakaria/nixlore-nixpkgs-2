From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack-reference: 3.9.0 -> 3.9.1
Date: Sun, 04 Apr 2021 23:22:06 +0000
Message-ID: <118509.c813115251@nixpkgs.nixlore.dev>
In-Reply-To: <118509@nixpkgs.nixlore.dev>
References: <118509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118509#issuecomment-813115251
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118509` at 9655bb9a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  156 packages marked as broken and skipped:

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

  2454 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- almonds
- ...

  28 packages built successfully:

- arpack
- auditBlasHook
- blas
- csdp
- lapack
- liblapack (lapack-reference)
- python38Packages.bottleneck
- python38Packages.httplib2
- python38Packages.matplotlib
- python38Packages.numexpr
- python38Packages.numpy
- python38Packages.oauth2client
- python38Packages.pillow
- python38Packages.pytest-randomly
- python38Packages.reportlab
- python38Packages.tables
- python39Packages.bottleneck
- python39Packages.httplib2
- python39Packages.matplotlib
- python39Packages.numexpr
- python39Packages.numpy
- python39Packages.oauth2client
- python39Packages.pillow
- python39Packages.pytest-randomly
- python39Packages.tables
- qrupdate
- suitesparse (suitesparse_5_3)
- sundials

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/science/math/liblapack/default.nix:59:3:
```
   |
59 |   meta = with lib; {
   |   ^
```
