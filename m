From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: launch gcompris on ubuntu
Date: Thu, 26 Nov 2020 11:27:34 +0000
Message-ID: <105024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105024
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Launching gcompris give me a coredump :
```
Qt: Session management error: None of the authentication protocols specified are supported
Unable to load translation for locale  "fr_FR" , use en_US by default
exeCount set to:  3
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
[1]    32359 abort (core dumped)  /nix/store/kfzqgka7yyszbr5yw3649fx1izbflwfd-gcompris-0.98/bin/gcompris-qt
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.gcompris (on Ubuntu)
2. launch gcompris

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105024
