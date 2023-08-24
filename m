From: "Benjamin Staffin" <bstaffin@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hddfancontrol: Fix license field
Date: Thu, 24 Aug 2023 14:41:12 +0000
Message-ID: <251184.patch.201303ccbc84@nixpkgs.nixlore.dev>
In-Reply-To: <251184@nixpkgs.nixlore.dev>
References: <251184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251184/commits/201303ccbc845fca7295aa9e6772298a1f597c0c
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/hddfancontrol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/hddfancontrol/default.nix b/pkgs/tools/system/hddfancontrol/default.nix
index 5a4aeaa3a53ea..117acd7f75311 100644
--- a/pkgs/tools/system/hddfancontrol/default.nix
+++ b/pkgs/tools/system/hddfancontrol/default.nix
@@ -28,7 +28,7 @@ python3Packages.buildPythonPackage rec {
   meta = with lib; {
     description = "Dynamically control fan speed according to hard drive temperature on Linux";
     homepage = "https://github.com/desbma/hddfancontrol";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ benley ];
   };
 }
