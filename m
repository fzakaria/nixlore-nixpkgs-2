From: "f0x52" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fortune: refactor remove trailing whitespace
Date: Sun, 01 May 2022 16:20:13 +0000
Message-ID: <171153.patch.15dc34c715c9@nixpkgs.nixlore.dev>
In-Reply-To: <171153@nixpkgs.nixlore.dev>
References: <171153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171153/commits/15dc34c715c93cc4f08f4dcff0e4088641c451b6
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fortune/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 659a38017f3d..3e6ebb2f0d67 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
      my_exe(
     --
   '') ];
-  
+
   postFixup = ''
     rm -f $out/share/fortunes/men-women*
   '';
