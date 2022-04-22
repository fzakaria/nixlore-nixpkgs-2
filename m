From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frotz: 2.53 -> 2.54
Date: Fri, 22 Apr 2022 20:10:20 +0000
Message-ID: <169849.patch.e082e9302f1c@nixpkgs.nixlore.dev>
In-Reply-To: <169849@nixpkgs.nixlore.dev>
References: <169849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169849/commits/e082e9302f1c55d803a19dd3859a85718d288d7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frotz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/frotz/default.nix b/pkgs/games/frotz/default.nix
index 9b5256fc1c72..822ecd3094bd 100644
--- a/pkgs/games/frotz/default.nix
+++ b/pkgs/games/frotz/default.nix
@@ -10,7 +10,7 @@
 , lib, stdenv }:
 
 stdenv.mkDerivation rec {
-  version = "2.53";
+  version = "2.54";
   pname = "frotz";
 
   src = fetchFromGitLab {
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "DavidGriffith";
     repo = "frotz";
     rev = version;
-    sha256 = "sha256-xVC/iE71W/Wdy5aPGH9DtcVAHWCcg3HkEA3iDV6OYUo=";
+    sha256 = "sha256-rBLe6mHkjWfDoY4xBKYTHm54lPtPbIeOLvagwc6wLTs=";
   };
 
   nativeBuildInputs = [ which pkg-config ];
