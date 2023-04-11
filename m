From: "Andreas Bielawski" <brawl@nyanya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdecrypt: add darwin to supported platforms
Date: Tue, 11 Apr 2023 17:11:54 +0000
Message-ID: <225776.patch.d12701fed117@nixpkgs.nixlore.dev>
In-Reply-To: <225776@nixpkgs.nixlore.dev>
References: <225776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225776/commits/d12701fed117b06d771da92c2efc20a902891f7b
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cdecrypt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cdecrypt/default.nix b/pkgs/development/tools/cdecrypt/default.nix
index ef14ac5b4090..bcbe34c886c1 100644
--- a/pkgs/development/tools/cdecrypt/default.nix
+++ b/pkgs/development/tools/cdecrypt/default.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/VitaSmith/cdecrypt/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ hughobrien ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
