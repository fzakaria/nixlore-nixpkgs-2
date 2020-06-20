From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] Cosmetic
Date: Sat, 20 Jun 2020 11:11:26 +0000
Message-ID: <91160.patch.b132065a431e@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b132065a431e73410cbca167118ab353647c47d6
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/QHD/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
index 6b53d5e77385..86b2eb401168 100644
--- a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
@@ -5,7 +5,7 @@
   imports = [
     ../.
   ];
-  # fix font sizes in X
+  # Fix font sizes in X
   services.xserver.dpi = 210;
   fonts.fontconfig.dpi = 210;
 }
