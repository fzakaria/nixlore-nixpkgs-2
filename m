From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vlock: Set meta.mainProgram
Date: Wed, 23 Aug 2023 21:58:04 +0000
Message-ID: <251049.patch.74482c9d6a84@nixpkgs.nixlore.dev>
In-Reply-To: <251049@nixpkgs.nixlore.dev>
References: <251049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251049/commits/74482c9d6a841a982748d216c40cf78ba1f3ef9c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/vlock/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/screensavers/vlock/default.nix b/pkgs/misc/screensavers/vlock/default.nix
index 1602c94c09922..c156373f14813 100644
--- a/pkgs/misc/screensavers/vlock/default.nix
+++ b/pkgs/misc/screensavers/vlock/default.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = [ ];
     platforms = platforms.linux;
+    mainProgram = "vlock";
   };
 }
