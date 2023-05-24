From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] librclone: Spell "postBuild" correctly
Date: Wed, 24 May 2023 17:14:18 +0000
Message-ID: <233854.patch.3686b115e461@nixpkgs.nixlore.dev>
In-Reply-To: <233854@nixpkgs.nixlore.dev>
References: <233854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233854/commits/3686b115e461d77d50412663ec14cc174a1749bd
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librclone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librclone/default.nix b/pkgs/development/libraries/librclone/default.nix
index dbf46ab398bd..3b8bf83364c9 100644
--- a/pkgs/development/libraries/librclone/default.nix
+++ b/pkgs/development/libraries/librclone/default.nix
@@ -14,7 +14,7 @@ in buildGoModule rec {
     runHook preBuild
     cd librclone
     go build --buildmode=c-shared -o librclone${ext} github.com/rclone/rclone/librclone
-    runHook postBuildd
+    runHook postBuild
   '';
 
   installPhase = ''
