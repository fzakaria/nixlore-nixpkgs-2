From: "4825764518" <4825764518@purelymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qalculate-qt: update supported platforms
Date: Thu, 24 Nov 2022 10:32:48 +0000
Message-ID: <202657.patch.9c363bae166f@nixpkgs.nixlore.dev>
In-Reply-To: <202657@nixpkgs.nixlore.dev>
References: <202657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202657/commits/9c363bae166f0581fb3cd6eb709baa95ee6c0c2f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/qalculate-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/qalculate-qt/default.nix b/pkgs/applications/science/math/qalculate-qt/default.nix
index 099f0ec6067c..6050438e1d92 100644
--- a/pkgs/applications/science/math/qalculate-qt/default.nix
+++ b/pkgs/applications/science/math/qalculate-qt/default.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
     homepage = "http://qalculate.github.io";
     maintainers = with maintainers; [ _4825764518 ];
     license = licenses.gpl2Plus;
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.linux;
   };
 }
