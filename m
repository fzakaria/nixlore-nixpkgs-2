From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/builders/packages/opengl: Convert to CommonMark.
Date: Tue, 01 Dec 2020 05:30:36 +0000
Message-ID: <105485.rc533082285@nixpkgs.nixlore.dev>
In-Reply-To: <105485.patch.28969a52fadf@nixpkgs.nixlore.dev>
References: <105485@nixpkgs.nixlore.dev> <105485.patch.28969a52fadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105485#discussion_r533082285
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/opengl.section.md b/doc/builders/packages/opengl.section.md
> @@ -0,0 +1,15 @@
> [...]
> +
> +OpenGL support varies depending on which hardware is used and which drivers are available and loaded.
> +
> +Broadly, we support both GL vendors: Mesa and nVidia.
> +
> +## NixOS Desktop
> +
> +The NixOS desktop or other non-headless configurations are the primary target for OpenGL libraries and applications. The current solution for discovering which drivers are available is based on [libglvnd](https://gitlab.freedesktop.org/glvnd/libglvnd). `libglvnd` performs "vendor-neutral dispatch", trying a variety of techniques to find the system's GL implementation. In practice, this will be either via standard GLX for X11 users or EGL for Wayland users, and supporting either nVidia or Mesa extensions.

```suggestion
The NixOS desktop or other non-headless configurations are the primary target for OpenGL libraries and applications. The current solution for discovering which drivers are available is based on [libglvnd](https://gitlab.freedesktop.org/glvnd/libglvnd). `libglvnd` performs "vendor-neutral dispatch", trying a variety of techniques to find the system's GL implementation. In practice, this will be either via standard GLX for X11 users or EGL for Wayland users, and supporting either NVIDIA or Mesa extensions.
```
