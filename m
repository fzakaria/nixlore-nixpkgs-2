From: "Aleksandr Parfenov" <asp437@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kbdd: gpl2 (deprecated) -> gpl2Plus
Date: Wed, 12 May 2021 20:38:52 +0000
Message-ID: <122768.patch.a61dfbecc665@nixpkgs.nixlore.dev>
In-Reply-To: <122768@nixpkgs.nixlore.dev>
References: <122768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122768/commits/a61dfbecc66588a314d9bc6ddcf661c2a3824380
X-GitHub-Login: asp437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/kbdd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/kbdd/default.nix b/pkgs/applications/window-managers/kbdd/default.nix
index faec3f5dc185..2aade3607451 100644
--- a/pkgs/applications/window-managers/kbdd/default.nix
+++ b/pkgs/applications/window-managers/kbdd/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Simple daemon and library to make per window layout using XKB";
     homepage = "https://github.com/qnikst/kbdd";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.wedens ];
   };
