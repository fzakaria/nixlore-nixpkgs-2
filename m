From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: use wrapQtAppsHook
Date: Tue, 02 Jun 2020 13:47:00 +0000
Message-ID: <89345.c637554461@nixpkgs.nixlore.dev>
In-Reply-To: <89345@nixpkgs.nixlore.dev>
References: <89345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89345#issuecomment-637554461
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to launch on Ubuntu 18.04. Had similar troubles with other GTK apps on Ubuntu before, so take with a grain of salt.
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-89345]$ olive-editor

(process:980): Gtk-WARNING **: 09:45:56.615: Locale not supported by C library.
        Using the fallback 'C' locale.
Gtk-Message: 09:45:56.812: Failed to load module "canberra-gtk-module"
Gtk-Message: 09:45:56.812: Failed to load module "canberra-gtk-module"
2020-06-02T09:45:56 [WARNING] qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
2020-06-02T09:45:56 [WARNING] qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
2020-06-02T09:45:56 [FATAL] Could not initialize GLX
Aborted (core dumped)
```
