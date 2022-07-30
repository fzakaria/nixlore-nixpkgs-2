From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] kmymoney: add maintainers aidalgol and das-g
Date: Sat, 30 Jul 2022 14:33:50 +0000
Message-ID: <183973.patch.d9cc0419c95a@nixpkgs.nixlore.dev>
In-Reply-To: <183973@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973/commits/d9cc0419c95a9ed6150cd34d24bf30f32f316b56
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aidalgol agreed here: https://github.com/NixOS/nixpkgs/pull/183973#issuecomment-1203225836
---
 pkgs/applications/office/kmymoney/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 7a29b4ed3d58..3f17e46023ab 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -73,5 +73,6 @@ stdenv.mkDerivation rec {
     homepage = "https://kmymoney.org/";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ aidalgol das-g ];
   };
 }
