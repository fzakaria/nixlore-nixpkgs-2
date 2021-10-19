From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Tue, 19 Oct 2021 04:22:53 +0000
Message-ID: <141296.c946355650@nixpkgs.nixlore.dev>
In-Reply-To: <141296@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#issuecomment-946355650
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still doesn't entirely seem to function:
> 
> ```shell
> [nix-shell:~/.cache/nixpkgs-review/pr-141296]$ ./results/rpcs3/bin/rpcs3
> Debugger: 0
> Failed to set RLIMIT_MEMLOCK size to 2 GiB. Try to update your system configuration.
> Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
> qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
> 
> Aborted (core dumped)
> ```

...interesting, it works for me on 21.05. I'm using Plasma, if that changes anything. Could we just bump stdenv to gcc11 for 21.11? ^_^

In all seriousness though, I'll look into this after work.
