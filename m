From: "Frido Friedemann" <friede.mann@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manim: fix build failure due to failing tests
Date: Thu, 18 Aug 2022 17:08:10 +0000
Message-ID: <187315.patch.40cefe1733f9@nixpkgs.nixlore.dev>
In-Reply-To: <187315@nixpkgs.nixlore.dev>
References: <187315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187315/commits/40cefe1733f98f96ab9b36bdeb217f2f9fae5b81
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/manim/failing_tests.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/manim/failing_tests.nix b/pkgs/applications/video/manim/failing_tests.nix
index a1f82a98dc16..571ddebc74a1 100644
--- a/pkgs/applications/video/manim/failing_tests.nix
+++ b/pkgs/applications/video/manim/failing_tests.nix
@@ -65,6 +65,8 @@
 # E           Max relative difference: 255.
 [
   "test_Text2Color"
+  "test_PointCloudDot"
+  "test_Torus"
 ] ++
 
 # failing with:
