From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-control-center graphical output stops (GNOME 42)
Date: Sat, 02 Apr 2022 23:39:23 +0000
Message-ID: <166980.c1086742554@nixpkgs.nixlore.dev>
In-Reply-To: <166980@nixpkgs.nixlore.dev>
References: <166980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166980#issuecomment-1086742554
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it matters, but `gnome-control-center` fails with the following error for me:
```css
runner@03ba52370c61:~/vnc-gnome/hello$ GSK_RENDERER=cairo GDK_SYNCHRONIZE=1 gnome-control-center 
libGL error: MESA-LOADER: failed to open swrast: /nix/store/1jzl8nawbli2g2x94p6255wcs7m0w9al-libdrm-2.4.109/lib/libdrm_nouveau.so.2: undefined symbol: drmCloseBufferHandle (search paths /nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast

(gnome-control-center:1138): Clutter-CRITICAL **: 23:38:19.524: Unable to initialize Clutter: Unable to initialize the Clutter backend: no available drivers found.
**
cc-object-storage:ERROR:../shell/cc-object-storage.c:167:cc_object_storage_add_object: assertion failed: (G_IS_OBJECT (object))
Bail out! cc-object-storage:ERROR:../shell/cc-object-storage.c:167:cc_object_storage_add_object: assertion failed: (G_IS_OBJECT (object))
Aborted (core dumped)
```
