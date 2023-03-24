From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: libs to enable wayland native
Date: Fri, 24 Mar 2023 09:19:31 +0000
Message-ID: <160234.c1482489225@nixpkgs.nixlore.dev>
In-Reply-To: <160234@nixpkgs.nixlore.dev>
References: <160234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160234#issuecomment-1482489225
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting the same issue as [halturin](https://github.com/halturin), but I'm running home-manager on Ubuntu 22.04. Haven't made the complete switch to NixOS yet. I've tried starting vivaldi with `nixGL vivaldi`, but I still get the same message.
> 
> ```
> $ nixGL vivaldi
> Opening in existing browser session.
> [3167:3167:0100/000000.296651:ERROR:egl_util.cc(44)] Failed to load GLES library: /nix/store/r47wnjpbgr0bggy21yppf53h3vd6jp9s-vivaldi-5.4.2753.47/opt/vivaldi/libGLESv2.so: libwayland-client.so.0: cannot open shared object file: No such file or directory
> ```

This is a different bug. Fixed in #222718.

I think, this can be closed, as its contribution is effectively in upstream already.
