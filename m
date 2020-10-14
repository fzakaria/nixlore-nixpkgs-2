From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digikam is broken on release-20.09
Date: Wed, 14 Oct 2020 10:45:34 +0000
Message-ID: <98879.c708321339@nixpkgs.nixlore.dev>
In-Reply-To: <98879@nixpkgs.nixlore.dev>
References: <98879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98879#issuecomment-708321339
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digikam now builds (thanks to #99473), but it doesn't work (NixOS 20.09.20201009.0b8799e):
```
$ digikam
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb, wayland-org.kde.kwin.qpa.

Aborted (core dumped)
```

@ttuegel Any idea what can cause that?
