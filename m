From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/rofi-rbw/default.nix
Date: Sun, 01 May 2022 18:54:21 +0000
Message-ID: <171160.patch.a51d7fe682d5@nixpkgs.nixlore.dev>
In-Reply-To: <171160@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160/commits/a51d7fe682d5f1216b32d8f4a911bdeda4986744
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-rbw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
index bcfea1724a5a..6a631d5a9508 100644
--- a/pkgs/applications/misc/rofi-rbw/default.nix
+++ b/pkgs/applications/misc/rofi-rbw/default.nix
@@ -13,8 +13,8 @@ buildPythonApplication rec {
   };
 
   propagatedBuildInputs = [ configargparse ];
-  
-  pythonImportsCheck = [ "rofi_rbw" ];  
+
+  pythonImportsCheck = [ "rofi_rbw" ];
 
   meta = with lib; {
     description = "Rofi frontend for Bitwarden";
