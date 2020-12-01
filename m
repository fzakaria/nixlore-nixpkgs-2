From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mindustry doesn't run on wayland
Date: Tue, 01 Dec 2020 16:05:40 +0000
Message-ID: <105592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running Mindustry on Wayland requires XWayland, which is unnecessary if Mindustry is built correctly.
```
Error `arc.backend.sdl.SDLError: wayland not available`.
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p mindustry
2. SDL_VIDEODRIVER=wayland mindustry

**Expected behavior**
Mindustry should be built against system glew with wayland support so it can run natively under wayland.

**Additional context**
https://github.com/Anuken/Mindustry/issues/1393
https://github.com/Anuken/Arc/pull/15

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105592
