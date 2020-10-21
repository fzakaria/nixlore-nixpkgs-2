From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Wed, 21 Oct 2020 14:03:51 +0000
Message-ID: <101186.c713601549@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-713601549
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run ``sha1sum /run/opengl-driver/lib/dri/* | sort``, I get the impression that i915 and i965 are the same thing, but maybe I'm interpreting the data wrong:
```
09228a72072a39057503b7134df32b571b7c30aa  /run/opengl-driver/lib/dri/vdpau_drv_video.la
16c6e4903163972effd8d49be205b29ed21948cb  /run/opengl-driver/lib/dri/nouveau_drv_video.so
16c6e4903163972effd8d49be205b29ed21948cb  /run/opengl-driver/lib/dri/r600_drv_video.so
16c6e4903163972effd8d49be205b29ed21948cb  /run/opengl-driver/lib/dri/radeonsi_drv_video.so
1bb31144521541f631bbe44900e68449b2752447  /run/opengl-driver/lib/dri/nvidia_drv_video.so
1bb31144521541f631bbe44900e68449b2752447  /run/opengl-driver/lib/dri/s3g_drv_video.so
1bb31144521541f631bbe44900e68449b2752447  /run/opengl-driver/lib/dri/vdpau_drv_video.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/iris_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/kms_swrast_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/nouveau_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/r300_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/r600_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/radeonsi_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/swrast_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/virtio_gpu_dri.so
4b3f6deb03043548ef7dabfb520475301174616d  /run/opengl-driver/lib/dri/vmwgfx_dri.so
6aedf39f183d4714521c79acab57f0201f2981bd  /run/opengl-driver/lib/dri/iHD_drv_video.so
7f9749c3e87f7fa597cc79a482adbcbd2f43d929  /run/opengl-driver/lib/dri/i915_dri.so
7f9749c3e87f7fa597cc79a482adbcbd2f43d929  /run/opengl-driver/lib/dri/i965_dri.so
7f9749c3e87f7fa597cc79a482adbcbd2f43d929  /run/opengl-driver/lib/dri/nouveau_vieux_dri.so
7f9749c3e87f7fa597cc79a482adbcbd2f43d929  /run/opengl-driver/lib/dri/r200_dri.so
7f9749c3e87f7fa597cc79a482adbcbd2f43d929  /run/opengl-driver/lib/dri/radeon_dri.so
ee66a5f17dfdff4a5d0aeda458e4a22a4352c898  /run/opengl-driver/lib/dri/i965_drv_video.la
fa0dfd84d9209b598376c6305c1ec636422848fa  /run/opengl-driver/lib/dri/i965_drv_video.so
```
