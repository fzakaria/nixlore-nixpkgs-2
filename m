From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/package-management/nixpkgs-review/default.nix
Date: Thu, 29 Jul 2021 13:01:59 +0000
Message-ID: <131950.patch.58e0f3ee75b3@nixpkgs.nixlore.dev>
In-Reply-To: <131950@nixpkgs.nixlore.dev>
References: <131950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131950/commits/58e0f3ee75b388dd43681fd1de67e5e70e271e4f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixpkgs-review/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
index 7cb4695209d3..9b4b37a232ca 100644
--- a/pkgs/tools/package-management/nixpkgs-review/default.nix
+++ b/pkgs/tools/package-management/nixpkgs-review/default.nix
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   makeWrapperArgs = [
-    "--prefix" "PATH" ":" "${lib.makeBinPath [ nixUnstable git ]"}
+    "--prefix" "PATH" ":" "${lib.makeBinPath [ nixUnstable git ]}"
   ];
 
   doCheck = false;
