From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sddm-unstable
Date: Fri, 26 May 2023 17:10:21 +0000
Message-ID: <233965.c1564686282@nixpkgs.nixlore.dev>
In-Reply-To: <233965@nixpkgs.nixlore.dev>
References: <233965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233965#issuecomment-1564686282
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice :)

may I add a request also for a sddm.wayland module option that adds to the sddm.conf: 

```
[General]
DisplayServer=wayland
GreeterEnvironment=QT_WAYLAND_SHELL_INTEGRATION=layer-shell

[Wayland]
CompositorCommand=kwin_wayland_wrapper --no-kactivities --no-lockscreen --locale1
```

or similar (this is just what I am using).

sddm wayland has been working fine for the past few months or so, even with multiple monitors.
