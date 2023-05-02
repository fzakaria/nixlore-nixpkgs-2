From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu_top: init at 0.1.7
Date: Tue, 02 May 2023 19:57:13 +0000
Message-ID: <229378.c1532066018@nixpkgs.nixlore.dev>
In-Reply-To: <229378@nixpkgs.nixlore.dev>
References: <229378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229378#issuecomment-1532066018
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TUI mode works great.
GUI mode does not seem to be working: 

```sh
$ nix run github:geri1701/nixpkgs/submit/amdgpu_top#amdgpu_top -- --gui
thread 'main' panicked at 'Failed to initialize any backend! Wayland status: NoWaylandLib X11 status: LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libX11.so.6: cannot open shared object file: No such file or directory); opening library failed (libX11.so: cannot open shared object file: No such file or directory)" })', /build/cargo-vendor-dir/winit-0.28.3/src/platform_impl/linux/mod.rs:757:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
