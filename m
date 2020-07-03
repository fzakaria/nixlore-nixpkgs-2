From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Fri, 03 Jul 2020 20:10:04 +0000
Message-ID: <92219.c653666622@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-653666622
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried enabling it through `Preferences ‣ System ‣ Cycles Render Devices`, but I get:

```
No compatible GPUs found for path tracing
Cycles will render on CPU
```

I'm using a Radeon RX 590.

It seems like OpenCL drivers aren't enabled by default, but can be enabled through `hardware.opengl.extraPackages`.
