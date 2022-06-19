From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cmake: add myself as maintainer
Date: Sun, 19 Jun 2022 05:12:39 +0000
Message-ID: <178206.patch.cd39674dc035@nixpkgs.nixlore.dev>
In-Reply-To: <178206@nixpkgs.nixlore.dev>
References: <178206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178206/commits/cd39674dc035c5c46208e4a058e650d349069aff
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 84264fda4705..5c0ef260c786 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation rec {
     '';
     changelog = "https://cmake.org/cmake/help/v${lib.versions.majorMinor version}/release/${lib.versions.majorMinor version}.html";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ttuegel lnl7 ];
+    maintainers = with maintainers; [ ttuegel lnl7 AndersonTorres ];
     platforms = platforms.all;
     broken = (qt5UI && stdenv.isDarwin);
   };
