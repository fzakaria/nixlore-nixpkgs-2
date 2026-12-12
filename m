From: "Holiu" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] notepad-next: adopt package
Date: Sat, 12 Dec 2026 19:06:32 +0000
Message-ID: <601482.patch.85fcf5e4f473@nixpkgs.nixlore.dev>
In-Reply-To: <601482@nixpkgs.nixlore.dev>
References: <601482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601482/commits/85fcf5e4f473a4dfe2c2949e3f361a38d1c530bb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ae317a2b33510ce74ca2b6dbfbd20908f171046)
---
 pkgs/by-name/no/notepad-next/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
index 0497d4e13b2f..72ed17c8c341 100644
--- a/pkgs/by-name/no/notepad-next/package.nix
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform, reimplementation of Notepad++";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Holiu0618 ];
     broken = stdenv.hostPlatform.isAarch64;
     mainProgram = "NotepadNext";
   };
