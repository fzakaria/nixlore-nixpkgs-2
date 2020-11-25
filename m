From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: 7.0.0.1035 -> 13.3.1.22
Date: Wed, 25 Nov 2020 10:01:00 +0000
Message-ID: <104880.c733603000@nixpkgs.nixlore.dev>
In-Reply-To: <104880@nixpkgs.nixlore.dev>
References: <104880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104880#issuecomment-733603000
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running in pr nix-shell causes this:

```console
Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/vfynhq88b11b1lgz8imchykvcv4cli0q-viber-7.0.0.1035/opt/viber/platforms" ...
Cannot load library /nix/store/vfynhq88b11b1lgz8imchykvcv4cli0q-viber-7.0.0.1035/opt/viber/plugins/platforms/libqxcb.so: (libxkbcommon-x11.so.0: cannot open sh
ared object file: No such file or directory)
QLibraryPrivate::loadPlugin failed on "/nix/store/vfynhq88b11b1lgz8imchykvcv4cli0q-viber-7.0.0.1035/opt/viber/plugins/platforms/libqxcb.so" : "Cannot load libr
ary /nix/store/vfynhq88b11b1lgz8imchykvcv4cli0q-viber-7.0.0.1035/opt/viber/plugins/platforms/libqxcb.so: (libxkbcommon-x11.so.0: cannot open shared object file
: No such file or directory)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, webg
l, xcb.

Aborted (core dumped)
```
