From: "Corbin Simpson" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update doc/builders/packages/opengl.section.md
Date: Mon, 30 Nov 2020 20:25:40 +0000
Message-ID: <105485.patch.28969a52fadf@nixpkgs.nixlore.dev>
In-Reply-To: <105485@nixpkgs.nixlore.dev>
References: <105485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105485/commits/28969a52fadf8a44be04bb0c4b6ed3e5c42b2cec
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA™

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 doc/builders/packages/opengl.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/packages/opengl.section.md b/doc/builders/packages/opengl.section.md
index fa3004bfb989..6866bf89221a 100644
--- a/doc/builders/packages/opengl.section.md
+++ b/doc/builders/packages/opengl.section.md
@@ -6,7 +6,7 @@ Broadly, we support both GL vendors: Mesa and NVIDIA.
 
 ## NixOS Desktop
 
-The NixOS desktop or other non-headless configurations are the primary target for OpenGL libraries and applications. The current solution for discovering which drivers are available is based on [libglvnd](https://gitlab.freedesktop.org/glvnd/libglvnd). `libglvnd` performs "vendor-neutral dispatch", trying a variety of techniques to find the system's GL implementation. In practice, this will be either via standard GLX for X11 users or EGL for Wayland users, and supporting either nVidia or Mesa extensions.
+The NixOS desktop or other non-headless configurations are the primary target for OpenGL libraries and applications. The current solution for discovering which drivers are available is based on [libglvnd](https://gitlab.freedesktop.org/glvnd/libglvnd). `libglvnd` performs "vendor-neutral dispatch", trying a variety of techniques to find the system's GL implementation. In practice, this will be either via standard GLX for X11 users or EGL for Wayland users, and supporting either NVIDIA or Mesa extensions.
 
 ## Nix on GNU/Linux
 
