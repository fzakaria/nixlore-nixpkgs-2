From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gallia: add changelog to meta
Date: Thu, 09 Feb 2023 11:05:05 +0000
Message-ID: <215490.patch.474be6bb29a7@nixpkgs.nixlore.dev>
In-Reply-To: <215490@nixpkgs.nixlore.dev>
References: <215490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215490/commits/474be6bb29a7e039bd8aef34339f30322db13824
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gallia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index f86d807d4309..6c83a01ef0bb 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -54,6 +54,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Extendable Pentesting Framework for the Automotive Domain";
     homepage = "https://github.com/Fraunhofer-AISEC/gallia";
+    changelog = "https://github.com/Fraunhofer-AISEC/gallia/releases/tag/v${version}";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab rumpelsepp ];
     platforms = platforms.linux;
