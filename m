From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pw-viz: 0.1.0 -> 0.2.0
Date: Sun, 08 Jan 2023 12:35:32 +0000
Message-ID: <209590.c1374825763@nixpkgs.nixlore.dev>
In-Reply-To: <209590@nixpkgs.nixlore.dev>
References: <209590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209590#issuecomment-1374825763
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I see that many things regarding wayland get compiled: 
```
 Compiling wayland-scanner v0.29.5
 Compiling wayland-sys v0.29.5
 Compiling wayland-client v0.29.5
 Compiling wayland-commons v0.29.5...
```
 But it uses xwayland.
 When trying to start it with `WINIT_UNIX_BACKEND=wayland` it fails with
```
thread 'main' panicked at 'Failed to initialize Wayland backend: NoWaylandLib', /build/pw-viz-0.2.0-vendor.tar.gz/winit/src/platform_impl/linux/mod.rs:691:26
```
