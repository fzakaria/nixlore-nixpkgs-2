From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] imaginer: fix has
Date: Fri, 12 May 2023 14:10:48 +0000
Message-ID: <231479.patch.fa3c96d533a1@nixpkgs.nixlore.dev>
In-Reply-To: <231479@nixpkgs.nixlore.dev>
References: <231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231479/commits/fa3c96d533a1fbb6280a96d4dcc1f2cbccc1c36c
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/imaginer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
index 523a9052fb24..5e5b8a2fc1a6 100644
--- a/pkgs/applications/misc/imaginer/default.nix
+++ b/pkgs/applications/misc/imaginer/default.nix
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
     owner = "ImaginerApp";
     repo = "Imaginer";
     rev = "v${version}";
-    hash = "sha256-rmMCflFJaj1CCMuFhl8DWMl53pOtc0D+TYs4f32Kh9Y=";
+    hash = "sha256-1x5ebPdJFX7JDiakl278XLecEND9QKIw1QnFLEiMXJU=";
   };
 
   format = "other";
