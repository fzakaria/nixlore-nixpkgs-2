From: "Jay Bosamiya" <jaybosamiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifpal: remove platform restriction
Date: Tue, 18 Jul 2023 23:56:30 +0000
Message-ID: <244245.patch.e19a87ed6ccb@nixpkgs.nixlore.dev>
In-Reply-To: <244245@nixpkgs.nixlore.dev>
References: <244245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244245/commits/e19a87ed6ccb7ae12cddc365a2776b5076aa76dc
X-GitHub-Login: jaybosamiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/verifpal/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
index 2c02e1249d14..3d47dfa3abc5 100644
--- a/pkgs/tools/security/verifpal/default.nix
+++ b/pkgs/tools/security/verifpal/default.nix
@@ -31,6 +31,5 @@ buildGoModule rec {
     description = "Cryptographic protocol analysis for students and engineers";
     maintainers = with lib.maintainers; [ zimbatm ];
     license = with lib.licenses; [ gpl3 ];
-    platforms = [ "x86_64-linux" ];
   };
 }
