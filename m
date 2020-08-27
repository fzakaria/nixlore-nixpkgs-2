From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnvim crashes outside Nixos
Date: Thu, 27 Aug 2020 17:05:34 +0000
Message-ID: <96340.c682075915@nixpkgs.nixlore.dev>
In-Reply-To: <96340@nixpkgs.nixlore.dev>
References: <96340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96340#issuecomment-682075915
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I said that because of 
```
Cannot get default EGL display: EGL_BAD_PARAMETER
WaylandCompositor requires eglCreateImage and eglDestroyImage.
Nested Wayland compositor could not initialize EGL
```

But you are right, I had not realized that gnvim actually successfully starts.
