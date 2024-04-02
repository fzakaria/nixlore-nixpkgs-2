From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre doesn't run
Date: Tue, 02 Apr 2024 10:30:58 +0000
Message-ID: <132045.c2031642959@nixpkgs.nixlore.dev>
In-Reply-To: <132045@nixpkgs.nixlore.dev>
References: <132045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132045#issuecomment-2031642959
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patka-123 sorry for the late reply, but it's still true for me with `/nix/store/glic4pdqdl2rs4xirc1j406hyd16mcfz-calibre-7.1.0`:
```
$ nix-shell -p calibre --run calibre
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
/tmp/nix-shell-3617183-0/rc : ligne 3 : 3621404 Aborted                 (core dumped)calibre
```
(but it works great with `nixGL`)
