From: "thedaemon" <thedaemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender having GLX / OpenGL issue, won't launch.
Date: Fri, 25 Nov 2022 20:34:57 +0000
Message-ID: <202907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202907
X-GitHub-Login: thedaemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Blender crashes after a clean install, says cannot find GLX extension. Blender (3d) doesn't run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Here is my history exactly.
2. 54  sh <(curl -L https://nixos.org/nix/install) --daemon
   55  nix-env -qaP blender
   56  nix-env -qaP blender
   57  nix-env -iA nixpkgs.blender
   58  cd /nix/store/70yxqrmbf3bxjnfn0pbpbfyh9r5y1vkw-blender-3.3.1/bin/
   60  ./blender
3. Error message:
clay@claydoh:/nix/store/70yxqrmbf3bxjnfn0pbpbfyh9r5y1vkw-blender-3.3.1/bin$ ./blender
Warning: Falling back to the standard locale ("C")
Read prefs: /home/clay/.config/blender/3.3/config/userpref.blend
intern/ghost/intern/GHOST_WindowX11.cpp:191: X11 glXChooseVisual() failed, verify working openGL system!
initial window could not find the GLX extension
Writing: /tmp/blender.crash.txt
Segmentation fault (core dumped)

### Expected behavior
Blender to run. I did this today.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202907
