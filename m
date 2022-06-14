From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix semi-colon
Date: Tue, 14 Jun 2022 15:11:49 +0000
Message-ID: <177655.patch.65409424d4b1@nixpkgs.nixlore.dev>
In-Reply-To: <177655@nixpkgs.nixlore.dev>
References: <177655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177655/commits/65409424d4b156dbfe50b308a2bb4296141fca78
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/beekeeper-studio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
index 71cd79200c6c..3c9615754761 100644
--- a/pkgs/development/tools/database/beekeeper-studio/default.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/default.nix
@@ -35,6 +35,7 @@ in (
     platforms =
       appimage.meta.platforms
       ++ dmg-x86_64.meta.platforms
-      /* ++ dmg-aarch64.meta.platforms; */
+      /* ++ dmg-aarch64.meta.platforms */
+      ;
   };
 })
