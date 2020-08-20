From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Thu, 20 Aug 2020 21:15:44 +0000
Message-ID: <95874.c677909322@nixpkgs.nixlore.dev>
In-Reply-To: <95874@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#issuecomment-677909322
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also trying with drm support using:

```
sommelier --master  --display=wayland-0 --socket=wayland-1 --shm-driver=dmabuf --drm-device=/dev/dri/card0
sommelier --display=wayland-1 alacritty
```

Getting these errors:

```
MESA-LOADER: failed to open iris (search paths /run/opengl-driver/lib/dri)
failed to load driver: iris
MESA-LOADER: failed to open kms_swrast (search paths /run/opengl-driver/lib/dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
failed to load swrast driver
error: couldn't get display device
```

I have iris driver, but i did not dig too much yet, why it does not work.
