From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gallia: add rumpelsepp as maintainer
Date: Thu, 15 Dec 2022 09:17:44 +0000
Message-ID: <206209.patch.6c9748bb9670@nixpkgs.nixlore.dev>
In-Reply-To: <206209@nixpkgs.nixlore.dev>
References: <206209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206209/commits/6c9748bb96708dfefd8117887add3062c49e79e2
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gallia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index d3b10e71c052..f86d807d4309 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -55,7 +55,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Extendable Pentesting Framework for the Automotive Domain";
     homepage = "https://github.com/Fraunhofer-AISEC/gallia";
     license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [ fab rumpelsepp ];
     platforms = platforms.linux;
   };
 }
