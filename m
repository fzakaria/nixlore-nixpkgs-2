From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "meta.mainProgram additions"
Date: Sun, 13 Aug 2023 07:04:59 +0000
Message-ID: <248851.patch.deb5d86b6ccd@nixpkgs.nixlore.dev>
In-Reply-To: <248851@nixpkgs.nixlore.dev>
References: <248851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248851/commits/deb5d86b6ccdfe358e3ef8be7e2842bde8e8fe83
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrencode/default.nix | 1 -
 pkgs/tools/misc/xclip/default.nix               | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qrencode/default.nix b/pkgs/development/libraries/qrencode/default.nix
index a0e23813ade2..14a9b9904d9a 100644
--- a/pkgs/development/libraries/qrencode/default.nix
+++ b/pkgs/development/libraries/qrencode/default.nix
@@ -45,6 +45,5 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ adolfogc yana ];
     platforms = platforms.all;
-    mainProgram = "qrencode";
   };
 }
diff --git a/pkgs/tools/misc/xclip/default.nix b/pkgs/tools/misc/xclip/default.nix
index 2607cbf85612..7a250671413d 100644
--- a/pkgs/tools/misc/xclip/default.nix
+++ b/pkgs/tools/misc/xclip/default.nix
@@ -21,6 +21,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     mainProgram = "xclip";
     platforms = lib.platforms.all;
-    mainProgram = "xclip";
   };
 }
