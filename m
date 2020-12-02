From: "dude920228" <dude920228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Your video card does not support any of the supported OpenGL versions" on Ubuntu 16.04LTS
Date: Wed, 02 Dec 2020 00:12:23 +0000
Message-ID: <105632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105632
X-GitHub-Login: dude920228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have Godot 3.2.3-stable downloaded to my computer. After download, I could successfully create projects and fiddle with it for some time, but after I restarted my computer, an error message appeared which said: 

> Your video card does not support any of the supported OpenGL versions. Please  update your drivers or if you have a very old integrated GPU upgrade it.

 I have my nvidia drivers up to date and `glxinfo | grep version` outputs the following:
```
GLX version: 1.4
OpenGL core profile version string: 4.5.0 NVIDIA 384.130
OpenGL core profile shading language version string: 4.50 NVIDIA
OpenGL version string: 4.5.0 NVIDIA 384.130
OpenGL shading language version string: 4.50 NVIDIA
OpenGL ES profile version string: OpenGL ES 3.2 NVIDIA 384.130
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20

```
 I tried to run it from terminal to see the debug info and I got the following output:
 ```
Godot Engine v3.2.3.stable.official - https://godotengine.org
libGL error: No matching fbConfigs or visuals found
libGL error: failed to load driver: swrast
libGL error: No matching fbConfigs or visuals found
libGL error: failed to load driver: swrast
libGL error: No matching fbConfigs or visuals found
libGL error: failed to load driver: swrast
ERROR: initialize: Condition "!fbc" is true. Returned: ERR_UNCONFIGURED
   At: platform/x11/context_gl_x11.cpp:158.
ERROR: initialize: Condition "!fbc" is true. Returned: ERR_UNCONFIGURED
   At: platform/x11/context_gl_x11.cpp:158.
ERROR: is_viable: Error initializing GLAD
   At: drivers/gles2/rasterizer_gles2.cpp:166.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105632
