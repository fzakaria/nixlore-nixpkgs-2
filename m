From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 21.06.1 -> 22.01.0
Date: Wed, 08 Dec 2021 23:32:33 +0000
Message-ID: <149570.c989312490@nixpkgs.nixlore.dev>
In-Reply-To: <149570@nixpkgs.nixlore.dev>
References: <149570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149570#issuecomment-989312490
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15 (cherry-picked to master):
```
builder for '/nix/store/h1z73iikvyhqp7r9z8fic3z5b5v6ls9x-gdal-3.3.2.drv' failed with exit code 2; last 10 log lines:
  /nix/store/3npg6a8nc5vpcyw98v085cmlz7f78kgs-bash-5.1-p12/bin/bash /private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/libtool --mode=compile --silent --tag=CXX clang++ -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/port -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/gcore -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/alg -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/ogr -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/ogr/ogrsf_frmts -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/gnm -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/apps -DHAVE_AVX_AT_COMPILE_TIME -DHAVE_SSSE3_AT_COMPILE_TIME -DHAVE_SSE_AT_COMPILE_TIME -fpermissive  -Wall -Wextra -Winit-self -Wunused-parameter -Wformat -Werror=format-security -Wno-format-nonliteral -Wshorten-64-to-32 -Wshadow -Wmissing-include-dirs -Werror=vla -Wdate-time -Wnull-dereference -Wextra-semi -Wcomma -Wfloat-conversion -Wdocumentation -Wno-documentation-deprecated-sync -Wunused-private-field -Wmissing-declarations -Wnon-virtual-dtor -Woverloaded-virtual -fno-operator-names -Wzero-as-null-pointer-constant -Wimplicit-fallthrough  -I../vrt -I../mem -I../../ogr/ogrsf_frmts/mem -DGNM_ENABLED -I/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/port -I/nix/store/qlmzjna31i7w853l02jz5kfkc2734jn5-openjpeg-2.4.0-dev/include/openjpeg-2.4 -I/nix/store/yvz062ip2jsrzkkaqka6frrd7i3p5cjq-netcdf-4.8.0/include -I/nix/store/x3rbz8axlp3yjgkzypj79ddfaaxx842b-libpng-apng-1.6.37-dev -I/nix/store/x3rbz8axlp3yjgkzypj79ddfaaxx842b-libpng-apng-1.6.37-dev/include -I/nix/store/j4nm0ljg4fccf3j793nmzgpcif3hh1wm-libtiff-4.3.0-dev/include -I/nix/store/2in2vcnf5i7h6hb56d06xapfly56j4bb-libjpeg-turbo-2.1.0-dev -I/nix/store/2in2vcnf5i7h6hb56d06xapfly56j4bb-libjpeg-turbo-2.1.0-dev/include -I/nix/store/nb0j3bnywy8cfzam4yavlp6k26yd4410-zlib-1.2.11-dev -I/nix/store/nb0j3bnywy8cfzam4yavlp6k26yd4410-zlib-1.2.11-dev/include  -DGDAL_COMPILATION -DHAVE_POPPLER -DPOPPLER_MAJOR_VERSION=21 -DPOPPLER_MINOR_VERSION=12 -I/nix/store/f581n6jdssqydwyrz29j61i82facpvwl-poppler-glib-21.12.0-dev/include -I/nix/store/f581n6jdssqydwyrz29j61i82facpvwl-poppler-glib-21.12.0-dev/include/poppler   -DDO_NOT_USE_DEBUG_BOOL -c -o ../o/pdfdataset.lo pdfdataset.cpp
  pdfdataset.cpp:4985:16: error: no viable conversion from 'std::unique_ptr<GooString>' to 'GooString *'
      GooString* poMetadata = poCatalogPoppler->readMetadata();
                 ^            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  1 error generated.
  make[2]: *** [../../GDALmake.opt:648: ../o/pdfdataset.lo] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/frmts/pdf'
  make[1]: *** [GNUmakefile:15: pdf-install-obj] Error 2
  make[1]: Leaving directory '/private/tmp/nix-build-gdal-3.3.2.drv-0/source/gdal/frmts'
  make: *** [GNUmakefile:114: frmts-target] Error 2
```
