From: "Break Yang" <BreakDS@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/panda3d/default.nix
Date: Sat, 30 Oct 2021 18:06:43 +0000
Message-ID: <143874.patch.1217a4250ef9@nixpkgs.nixlore.dev>
In-Reply-To: <143874@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874/commits/1217a4250ef9089e2a60854f2c89105f106ebf16
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/panda3d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/panda3d/default.nix b/pkgs/development/python-modules/panda3d/default.nix
index 6e324e72932a..2afaafbedecb 100644
--- a/pkgs/development/python-modules/panda3d/default.nix
+++ b/pkgs/development/python-modules/panda3d/default.nix
@@ -60,6 +60,6 @@ in buildPythonPackage rec {
     changelog = "https://github.com/panda3d/panda3d/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ breakds ];
-    platforms = with platforms; linux;
+    platforms = platforms.linux;
   };
 }
