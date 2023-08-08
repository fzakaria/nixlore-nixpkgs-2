From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatcam: Rename input Rtree -> rtree
Date: Tue, 08 Aug 2023 19:37:03 +0000
Message-ID: <248004.patch.4e6726f97b61@nixpkgs.nixlore.dev>
In-Reply-To: <248004@nixpkgs.nixlore.dev>
References: <248004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248004/commits/4e6726f97b61108e6cc9784aa70d69a98e054a5d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/science/electronics/flatcam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/flatcam/default.nix b/pkgs/applications/science/electronics/flatcam/default.nix
index 5332eb291d6f..2235cf0b4a33 100644
--- a/pkgs/applications/science/electronics/flatcam/default.nix
+++ b/pkgs/applications/science/electronics/flatcam/default.nix
@@ -10,7 +10,7 @@
 , six
 , setuptools
 , dill
-, Rtree
+, rtree
 , pyopengl
 , vispy
 , ortools
@@ -55,7 +55,7 @@ buildPythonApplication rec {
     six
     setuptools
     dill
-    Rtree
+    rtree
     pyopengl
     vispy
     ortools
