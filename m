From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jameica: Added icon to desktop file
Date: Wed, 02 Mar 2022 19:08:24 +0000
Message-ID: <162523.patch.87b6c09b08d0@nixpkgs.nixlore.dev>
In-Reply-To: <162523@nixpkgs.nixlore.dev>
References: <162523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162523/commits/87b6c09b08d02f9fdbf11647d01706a2b0389f8b
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jameica/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
index 9ef7afcf958b..767a4202ae86 100644
--- a/pkgs/applications/office/jameica/default.nix
+++ b/pkgs/applications/office/jameica/default.nix
@@ -17,6 +17,7 @@ let
     comment = "Free Runtime Environment for Java Applications.";
     desktopName = "Jameica";
     genericName = "Jameica";
+    icon = "jameica";
     categories = [ "Office" ];
   };
 in
