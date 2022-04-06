From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Wed, 06 Apr 2022 08:52:09 +0000
Message-ID: <166085.c1090019630@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1090019630
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Single sign on

Never used it, so I can't confirm, but there are reports of issues with it even with much older Zoom versions - https://github.com/NixOS/nixpkgs/issues/73532

> Starting meetings from the browser

I too get a crash when opening meetings, from the browser or by entering a meeting ID. I had issues with it in the previous version as well. It worked me for 1 time though, didn't found anything interesting in the `strace`. The log has:

```
ZoomLauncher exit.
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
AVX2 model initialized!
This plugin does not support setting window opacity
This plugin does not support setting window opacity
AVX2 model initialized!
qt.scenegraph.general: Using sg animation driver
qt.scenegraph.general: Animation Driver: using vsync: 16.67 ms
qt.scenegraph.general: texture atlas dimensions: 2048x1024
zoom was exited due to a handled signal: 11 
```
