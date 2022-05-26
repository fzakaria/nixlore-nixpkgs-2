From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/64] flatcam: fix after daf490f1f9b5abd9ef9fe115e4d11a2b55a2ccbd
Date: Thu, 26 May 2022 00:18:21 +0000
Message-ID: <174634.patch.7f728d409f0d@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634/commits/7f728d409f0d88e28f3d72adfe8ee4692950ba47
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
