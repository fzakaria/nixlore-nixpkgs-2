From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: use latest ffmpeg
Date: Fri, 03 Jul 2020 01:08:23 +0000
Message-ID: <92080.r442092879@nixpkgs.nixlore.dev>
In-Reply-To: <92080@nixpkgs.nixlore.dev>
References: <92080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92080#pullrequestreview-442092879
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

was unable to build saga due to missing headers:
```
opencv.h:75:10: fatal error: opencv/cv.h: No such file or directory
   75 | #include <opencv/cv.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
make[5]: *** [Makefile:550: opencv_ml_tools.lo] Error 1
make[5]: *** [Makefile:550: opencv_fourier.lo] Error 1
make[5]: *** [Makefile:550: opencv_morphology.lo] Error 1
make[5]: *** [Makefile:550: opencv_nnet.lo] Error 1
make[5]: *** [Makefile:550: opencv_ml.lo] Error 1
make[5]: *** [Makefile:550: opencv_svd.lo] Error 1
make[5]: Leaving directory '/build/saga-7.6.3/src/tools/imagery/imagery_opencv'
make[4]: *** [Makefile:411: all-recursive] Error 1
make[4]: Leaving directory '/build/saga-7.6.3/src/tools/imagery'
make[3]: *** [Makefile:411: all-recursive] Error 1
make[3]: Leaving directory '/build/saga-7.6.3/src/tools'
make[2]: *** [Makefile:411: all-recursive] Error 1
make[2]: Leaving directory '/build/saga-7.6.3/src'
make[1]: *** [Makefile:517: all-recursive] Error 1
make[1]: Leaving directory '/build/saga-7.6.3'
make: *** [Makefile:428: all] Error 2
```
