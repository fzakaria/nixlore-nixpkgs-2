From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 11:39:31 +0000
Message-ID: <221229.c1474822634@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1474822634
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run github:euank/nixpkgs/anki-native#anki
```
```console
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
  File "/nix/store/vxzxklm3x743czaicb8l92dc20nia2ch-anki-2.1.60/bin/.anki-wrapped", line 9, in <module>
    sys.exit(run())
  File "/nix/store/vxzxklm3x743czaicb8l92dc20nia2ch-anki-2.1.60/lib/python3.9/site-packages/aqt/__init__.py", line 486, in run
    _run()
  File "/nix/store/vxzxklm3x743czaicb8l92dc20nia2ch-anki-2.1.60/lib/python3.9/site-packages/aqt/__init__.py", line 548, in _run
    pmLoadResult = pm.setupMeta()
  File "/nix/store/vxzxklm3x743czaicb8l92dc20nia2ch-anki-2.1.60/lib/python3.9/site-packages/aqt/profiles.py", line 130, in setupMeta
    res = self._loadMeta()
  File "/nix/store/vxzxklm3x743czaicb8l92dc20nia2ch-anki-2.1.60/lib/python3.9/site-packages/aqt/profiles.py", line 413, in _loadMeta
    traceback.print_stack()
resetting corrupt _global
Gtk-Message: 11:34:10.529: Failed to load module "appmenu-gtk-module"
Gtk-Message: 11:34:10.567: Failed to load module "canberra-gtk-module"
Gtk-Message: 11:34:10.568: Failed to load module "canberra-gtk-module"
Qt warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile) 
Qt warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile) 
Qt fatal: Could not initialize GLX 
Aborted (core dumped)
```
```
 uname --all
Linux pop-os 5.19.0-76051900-generic #202207312230~1663791054~22.04~28340d4 SMP PREEMPT_DYNAMIC Wed S x86_64 x86_64 x86_64 GNU/Linux
```
```
dz@pop-os:~/github.com/dzmitry-lahoda/lahoda-xyz$ nix --version
nix (Nix) 2.12.0
```
