From: "dnkmmr69420" <dnkmmr69420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opengl programs fail to launch (like kitty terminal)
Date: Sun, 18 Jun 2023 21:23:34 +0000
Message-ID: <239977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239977
X-GitHub-Login: dnkmmr69420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

on non NixOS systems, if you install the kitty terminal, it can't launch it because it uses opengl

**Steps To Reproduce**

1. type `nix profile install nixpkgs#kitty`
2. Type kitty
3. You get this error

```
Failed to set locale with LANG: en_US.UTF-8
[glfw error 65542]: GLX: No GLXFBConfigs returned
[glfw error 65545]: GLX: Failed to find a suitable GLXFBConfig
Failed to create GLFW temp window! This usually happens because of old/broken OpenGL drivers. kitty requires
```


**Expected behavior**

kitty launches normally

Nix version 2.15.1

**Additional context**

No opengl or vulkan programs can start

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239977
