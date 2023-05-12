From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] imaginer: 0.1.3 -> 0.1.5
Date: Fri, 12 May 2023 14:10:46 +0000
Message-ID: <231479.patch.bda02b6ed467@nixpkgs.nixlore.dev>
In-Reply-To: <231479@nixpkgs.nixlore.dev>
References: <231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231479/commits/bda02b6ed4676a95f9d5f3cf674499e6f20b1f78
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/imaginer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
index 3f2b99954e08..156cb26a3c29 100644
--- a/pkgs/applications/misc/imaginer/default.nix
+++ b/pkgs/applications/misc/imaginer/default.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "imaginer";
-  version = "0.1.3";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "ImaginerApp";
