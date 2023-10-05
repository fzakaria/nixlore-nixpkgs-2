From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lightburn_1.2.01_=E2=86=92_1.4.00?=
Date: Thu, 05 Oct 2023 22:00:43 +0000
Message-ID: <229515.c1749712626@nixpkgs.nixlore.dev>
In-Reply-To: <229515@nixpkgs.nixlore.dev>
References: <229515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229515#issuecomment-1749712626
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameswood Your 'fix/hack' worked for 1.4.01, Today I tried 1.4.03 but it doesn't work anymore.

```
❯ QT_QPA_PLATFORM=xcb ; LightBurn --version
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

[1]    234838 IOT instruction (core dumped)  LightBurn --version
```
