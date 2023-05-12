From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] imaginer: 0.1.5 -> 0.2.1
Date: Fri, 12 May 2023 14:10:49 +0000
Message-ID: <231479.patch.e014e11f7e36@nixpkgs.nixlore.dev>
In-Reply-To: <231479@nixpkgs.nixlore.dev>
References: <231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231479/commits/e014e11f7e36e3099cd17e6b7a7d45048895b9de
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/imaginer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
index 5e5b8a2fc1a6..f1ae49aeacfc 100644
--- a/pkgs/applications/misc/imaginer/default.nix
+++ b/pkgs/applications/misc/imaginer/default.nix
@@ -18,13 +18,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "imaginer";
-  version = "0.1.5";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "ImaginerApp";
     repo = "Imaginer";
     rev = "v${version}";
-    hash = "sha256-1x5ebPdJFX7JDiakl278XLecEND9QKIw1QnFLEiMXJU=";
+    hash = "sha256-041liw80q824mgfgh4zsz41kssz13apxkxyhipdg89hyx6k8gl5p=";
   };
 
   format = "other";
