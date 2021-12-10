From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-gmmlib: 21.3.3 -> 22.0.1, intel-media-driver: 21.4.3 -> 22.1.0
Date: Fri, 10 Dec 2021 22:06:38 +0000
Message-ID: <150138.c991336406@nixpkgs.nixlore.dev>
In-Reply-To: <150138@nixpkgs.nixlore.dev>
References: <150138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150138#issuecomment-991336406
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, nixpkgs-review isn't successful:
```
error: builder for '/nix/store/ivf1ypflh4hlljk857gjm033hcgb9v3c-intel-media-driver-21.4.3.drv' failed with exit code 2;
       last 10 log lines:
       > [ 70%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/linux/common/ddi/media_libva_common.cpp.o
       > /build/source/media_driver/linux/common/ddi/media_libva.cpp: In function 'VAStatus DdiMedia_InitMediaContext(VADriverContextP, int32_t, int32_t*, int32_t*, bool)':
       > /build/source/media_driver/linux/common/ddi/media_libva.cpp:1884:32: error: 'OpenGmm' was not declared in this scope
       >  1884 |         GMM_STATUS gmmStatus = OpenGmm(&mediaCtx->GmmFuncs);
       >       |                                ^~~~~~~
       > [ 70%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/linux/common/ddi/media_libva_util.cpp.o
       > make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:8112: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/linux/common/ddi/media_libva.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:247: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/ivf1ypflh4hlljk857gjm033hcgb9v3c-intel-media-driver-21.4.3.drv'.
error: 1 dependencies of derivation '/nix/store/dirvjghx0sbsh3kc4diwd4kwvlpydf73-review-shell.drv' failed to build
1 package failed to build:
intel-media-driver

2 packages built:
intel-compute-runtime intel-gmmlib
```
