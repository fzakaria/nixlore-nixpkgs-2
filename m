From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cmake: Add maintainer tmarkus
Date: Sun, 02 Apr 2023 13:48:46 +0000
Message-ID: <224368.patch.e81aca3ef833@nixpkgs.nixlore.dev>
In-Reply-To: <224368@nixpkgs.nixlore.dev>
References: <224368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224368/commits/e81aca3ef83339cafcae9906ca1feb4ee0982e42
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 6f6974e2928f..2c4883026fb0 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -166,7 +166,7 @@ stdenv.mkDerivation rec {
     '';
     changelog = "https://cmake.org/cmake/help/v${lib.versions.majorMinor version}/release/${lib.versions.majorMinor version}.html";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ttuegel lnl7 AndersonTorres ];
+    maintainers = with maintainers; [ ttuegel lnl7 AndersonTorres tmarkus ];
     platforms = platforms.all;
     broken = (qt5UI && stdenv.isDarwin);
   };
