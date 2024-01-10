From: "davidpa9708" <davidpa9708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL stopped working in Firefox
Date: Wed, 10 Jan 2024 01:43:36 +0000
Message-ID: <216493.c1884058803@nixpkgs.nixlore.dev>
In-Reply-To: <216493@nixpkgs.nixlore.dev>
References: <216493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216493#issuecomment-1884058803
X-GitHub-Login: davidpa9708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my output:

```
❯ nix shell 'nixpkgs#libva-utils' -c vainfo
Trying display: wayland
Trying display: x11
libva info: VA-API version 1.20.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
libva error: dlopen of /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so failed: libigdgmm.so.12: cannot open shared object file: No such file or directory
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/iHD_drv_video.so
libva info: va_openDriver() returns -1
libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib32/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/i965_drv_video.so
libva error: dlopen of /usr/lib/x86_64-linux-gnu/dri/i965_drv_video.so failed: libdrm_intel.so.1: cannot open shared object file: No such file or directory
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/i965_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```
