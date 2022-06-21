From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krusader does not run, and does not run well...
Date: Tue, 21 Jun 2022 13:35:54 +0000
Message-ID: <178445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178445
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Was not able to run krusader through nix-env -i ... , in a debian host.

And in nixos with `nix-shell -p krusader', all the icons are missing.

in the sequence of this package request: https://github.com/NixOS/nixpkgs/issues/178186

### Steps To Reproduce

1. install it
2. try to run it.

### Expected behavior

Run on host debian.

Having icons on host nixos.

### Screenshots

On debian host:

14:15:57.715-warning qt.glx unknown@0 # qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
14:15:57.721-warning qt.glx unknown@0 # qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
14:15:57.725-fatal default unknown@0 # Could not initialize GLX
Aborted

### Additional context

### Notify maintainers

### Metadata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178445
