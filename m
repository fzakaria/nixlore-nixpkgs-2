From: "timput" <tim@timput.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: add openscad file support
Date: Sat, 22 May 2021 03:15:19 +0000
Message-ID: <123957.patch.d0755bdb5f7e@nixpkgs.nixlore.dev>
In-Reply-To: <123957@nixpkgs.nixlore.dev>
References: <123957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123957/commits/d0755bdb5f7eb1b3f13da3b3ce5be3d1c57c2ce8
X-GitHub-Login: TimPut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 25a945824312..ac4050fc8c5b 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -23,6 +23,7 @@
 , opencascade-occt
 , pivy
 , pkg-config
+, ply
 , pycollada
 , pyside2
 , pyside2-tools
@@ -80,6 +81,7 @@ mkDerivation rec {
     ode
     opencascade-occt
     pivy
+    ply # for openSCAD file support
     pycollada
     pyside2
     pyside2-tools
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edc547a7964a..9b11bc832870 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23548,6 +23548,7 @@ in
       boost
       matplotlib
       pivy
+      ply
       pycollada
       pyside2
       pyside2-tools
