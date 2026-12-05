From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] powermanga: add iedame to maintainers
Date: Sat, 05 Dec 2026 12:19:06 +0000
Message-ID: <597910.patch.66450e4e2a59@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/66450e4e2a59615d45584278f6684373dd53e8f2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/powermanga/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 4c6f2727d623..d61ade705492 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -109,7 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
       power up your ship and get special powers, helpers and weapons.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      iedame
+    ];
     platforms = lib.platforms.all;
   };
 })
