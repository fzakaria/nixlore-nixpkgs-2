From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Fri, 28 Jan 2022 12:14:15 +0000
Message-ID: <157061.c1024158525@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1024158525
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> r
> libva info: VA-API version 1.13.0
> libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
> libva info: Trying to open /usr/lib/dri/radeonsi_drv_video.so
> libva info: Trying to open /usr/lib32/dri/radeonsi_drv_video.so
> libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/radeonsi_drv_video.so
> libva info: Trying to open /usr/lib/i386-linux-gnu/dri/radeonsi_drv_video.so
> libva info: va_openDriver() returns -1
> ```

Same here in firefox 97 beta 9 installed from the mozilla overlay using an intel gpu.
