From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Mon, 11 Sep 2023 09:19:36 +0000
Message-ID: <253717.c1713498327@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#issuecomment-1713498327
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes at startup for me with:

```
thread 'main' panicked at 'Failed to initialize any backend! Wayland status: NoCompositorListening X11 status: LibraryOpenError(OpenError { kind: Library, deta
il: "opening library failed (libX11.so.6: cannot open shared object file: No such file or directory); opening library failed (libX11.so: cannot open shared obj
ect file: No such file or directory)" })', /build/cargo-vendor-dir/winit-0.28.6/src/platform_impl/linux/mod.rs:757:9                                           
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace   
```
