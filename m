From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dosbox-staging: shorten meta.maintainers
Date: Tue, 14 Feb 2023 01:32:13 +0000
Message-ID: <216250.patch.323594ef1494@nixpkgs.nixlore.dev>
In-Reply-To: <216250@nixpkgs.nixlore.dev>
References: <216250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216250/commits/323594ef1494ff40a939a0f07fef3e64195a43d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `with` to make it more readable.
---
 pkgs/applications/emulators/dosbox-staging/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
index 880cfc0dbff1..35145aaf3808 100644
--- a/pkgs/applications/emulators/dosbox-staging/default.nix
+++ b/pkgs/applications/emulators/dosbox-staging/default.nix
@@ -111,10 +111,7 @@ stdenv.mkDerivation (self: {
     '';
     changelog = "https://github.com/dosbox-staging/dosbox-staging/releases/tag/v${self.version}";
     license = lib.licenses.gpl2Plus;
-    maintainers = [
-      lib.maintainers.joshuafern
-      lib.maintainers.AndersonTorres
-    ];
+    maintainers = with lib.maintainers; [ joshuafern AndersonTorres ];
     platforms = lib.platforms.unix;
     priority = 101;
   };
