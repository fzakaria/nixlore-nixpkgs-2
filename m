From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mavproxy: 1.8.50 -> 1.8.51
Date: Tue, 12 Jul 2022 07:20:52 +0000
Message-ID: <181191.patch.2459b54bff13@nixpkgs.nixlore.dev>
In-Reply-To: <181191@nixpkgs.nixlore.dev>
References: <181191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181191/commits/2459b54bff13cb3e66de38d85c5bddeedc68ab14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/robotics/mavproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
index 14cc2d8b4c2b..1b7c7e8adb20 100644
--- a/pkgs/applications/science/robotics/mavproxy/default.nix
+++ b/pkgs/applications/science/robotics/mavproxy/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonApplication rec {
   pname = "MAVProxy";
-  version = "1.8.50";
+  version = "1.8.51";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-dTdXmhm6sWZphLhcoKRDQ2Ir0hcu0ev0xCul2O9hAXg=";
+    sha256 = "sha256-z6dl8ZHgkRz3ixQOdbi9vTlgXh074YCSumnspdXopL0=";
   };
 
   postPatch = ''
