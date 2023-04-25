From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: 9.11.0 -> 9.12.0
Date: Tue, 25 Apr 2023 19:50:11 +0000
Message-ID: <228166.c1522332093@nixpkgs.nixlore.dev>
In-Reply-To: <228166@nixpkgs.nixlore.dev>
References: <228166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228166#issuecomment-1522332093
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested outside NixOS, doesn't run, but it may be normal because sometimes nix GUI program doesn't run...
```
[nix-shell:~/.cache/nixpkgs-review/pr-228166-1]$ YACReader

(process:29578): Gtk-WARNING **: 21:46:56.770: Locale not supported by C library.
	Using the fallback 'C' locale.
WARN  2023-04-25T21:46:56.983 qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile) 
WARN  2023-04-25T21:46:56.985 qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile) 
FATAL 2023-04-25T21:46:56.988 Could not initialize GLX 
Aborted (core dumped)
```
