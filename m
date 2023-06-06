From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Tue, 06 Jun 2023 13:34:43 +0000
Message-ID: <226867.c1578782880@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1578782880
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using wayland + plasma, so I think the dependencies is ok
```bash
 impure  ~/C/nixos-config   *~  QT_QPA_PLATFORMTHEME=qt5ct QT_QPA_PLATFORM=xcb genymotion                                                                                                           nix-shell-env 
Logging activities to file: /home/yswtrue/.Genymobile/genymotion.log
2023-06-06T21:26:22+08:00 [genymotion:654679] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: Job 1, 'QT_QPA_PLATFORMTHEME=qt5ct QT_Q…' terminated by signal SIGABRT (Abort)
```

and this is `Genymobile/genymotion.log`

```
 !  impure  ~/C/nixos-config   *~  cat ~/.Genymobile/genymotion.log                                                                                                                                nix-shell-env 
2023-06-06T00:45:28+08:00 [genymotion:359721] [qt.qpa.plugin.info] Could not load the Qt platform plugin "wayland" in "" even though it was found.
2023-06-06T00:45:28+08:00 [genymotion:359721] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T00:45:28+08:00 [genymotion:359721] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T00:45:38+08:00 [genymotion:359822] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T00:45:38+08:00 [genymotion:359822] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T00:46:30+08:00 [genymotion:360306] [qt.qpa.plugin.info] Could not load the Qt platform plugin "wayland" in "" even though it was found.
2023-06-06T00:46:30+08:00 [genymotion:360306] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T00:46:30+08:00 [genymotion:360306] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T00:49:24+08:00 [genymotion:361784] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T00:49:24+08:00 [genymotion:361784] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T00:50:24+08:00 [genymotion:362316] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T00:50:24+08:00 [genymotion:362316] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T01:01:40+08:00 [genymotion:389548] [qt.qpa.plugin.info] Could not load the Qt platform plugin "wayland" in "" even though it was found.
2023-06-06T01:01:40+08:00 [genymotion:389548] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T01:01:40+08:00 [genymotion:389548] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T01:01:48+08:00 [genymotion:389802] [qt.qpa.plugin.info] Could not load the Qt platform plugin "wayland" in "" even though it was found.
2023-06-06T01:01:48+08:00 [genymotion:389802] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T01:01:48+08:00 [genymotion:389802] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T01:03:23+08:00 [genymotion:390552] [qt.qpa.plugin.info] Could not load the Qt platform plugin "wayland" in "" even though it was found.
2023-06-06T01:03:23+08:00 [genymotion:390552] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T01:03:23+08:00 [genymotion:390552] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T21:24:32+08:00 [genymotion:652577] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T21:24:32+08:00 [genymotion:652577] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

2023-06-06T21:26:22+08:00 [genymotion:654679] [qt.qpa.plugin.info] Could not load the Qt platform plugin "xcb" in "" even though it was found.
2023-06-06T21:26:22+08:00 [genymotion:654679] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
```
