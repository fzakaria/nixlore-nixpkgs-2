From: "Jakub Skokan" <jakub.skokan@havefun.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bepasty: fix license to bsd2
Date: Thu, 11 May 2023 15:21:56 +0000
Message-ID: <231311.patch.b031ba3d529e@nixpkgs.nixlore.dev>
In-Reply-To: <231311@nixpkgs.nixlore.dev>
References: <231311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231311/commits/b031ba3d529e246fdbfa0d7b50e6621b7a96f8c4
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bepasty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
index ce080c155290..57467f72e22f 100644
--- a/pkgs/tools/misc/bepasty/default.nix
+++ b/pkgs/tools/misc/bepasty/default.nix
@@ -41,7 +41,7 @@ with python3.pkgs; buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/bepasty/bepasty-server";
     description = "Binary pastebin server";
-    license = lib.licenses.mit;
+    license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ aither64 makefu ];
   };
 }
