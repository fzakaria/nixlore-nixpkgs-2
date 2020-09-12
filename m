From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.0.2 -> 4.0.3
Date: Sat, 12 Sep 2020 08:44:58 +0000
Message-ID: <97792.c691447449@nixpkgs.nixlore.dev>
In-Reply-To: <97792@nixpkgs.nixlore.dev>
References: <97792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97792#issuecomment-691447449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build successfully on aarch64, but if I start the binary I get the error
```
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: “./result/bin/electrum” terminated by signal SIGABRT (Abort)
```

This is not a new error, but it would be nice to fix with this update.
