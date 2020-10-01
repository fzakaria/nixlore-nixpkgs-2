From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: wrap binaries in all outputs
Date: Thu, 01 Oct 2020 23:37:22 +0000
Message-ID: <92710.c702450788@nixpkgs.nixlore.dev>
In-Reply-To: <92710@nixpkgs.nixlore.dev>
References: <92710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92710#issuecomment-702450788
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qdbusviewer` is still broken today. Can we move towards merging this or figuring out the correct fix for `qdbusviewer` and any similarly broken apps?

For reference, `qdbusviewer` fails like this:

```console
$ qdbusviewer
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb, wayland-org.kde.kwin.qpa.

Aborted (core dumped)
```
