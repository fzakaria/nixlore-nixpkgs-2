From: "LuxoftAKutsan" <LuxoftAKutsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtcreator core dumped : Could not initialize GLX
Date: Tue, 20 Oct 2020 18:24:13 +0000
Message-ID: <101202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101202
X-GitHub-Login: LuxoftAKutsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1.  sh <(curl -L https://nixos.org/nix/install)
2. . ~/.nix-profile/etc/profile.d/nix.sh
2.  nix-shell -p qtcreator --run qtcreator

**Expected behavior**
qtcreator started

**Actual behavior**
QtCreator crashed
```
alex@alex-WorkStation:~$ nix-shell -p qtcreator --run qtcreator 

(process:13640): Gtk-WARNING **: 21:20:27.168: Locale not supported by C library.
	Using the fallback 'C' locale.
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
/tmp/nix-shell-13626-0/rc: line 1: 13640 Aborted                 (core dumped) qtcreator

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-48-generic, Linux Mint, 19.3 (Tricia)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(alex): `"nixos-20.03-20.03.3129.d3784204ba1, nixpkgs-20.09pre244104.5e199f944cf"`
 - nixpkgs: `/home/alex/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101202
