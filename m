From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failure
Date: Sun, 23 Apr 2023 15:09:09 +0000
Message-ID: <227823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227823
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland fails to build with error message:
```
wlroots-hyprland-nvidia> Dependency wayland-server found: NO found 1.21.0 but need: '>=1.22'
wlroots-hyprland-nvidia> Did not find CMake 'cmake'
wlroots-hyprland-nvidia> Found CMake: NO
wlroots-hyprland-nvidia> Run-time dependency wayland-server found: NO (tried pkgconfig and cmake)
wlroots-hyprland-nvidia> Looking for a fallback subproject for the dependency wayland-server
wlroots-hyprland-nvidia> 
wlroots-hyprland-nvidia> meson.build:105:0: ERROR: Neither a subproject directory nor a wayland.wrap file was found.
wlroots-hyprland-nvidia> 
wlroots-hyprland-nvidia> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227823
