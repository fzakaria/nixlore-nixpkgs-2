From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xclip: add meta.mainProgram
Date: Sat, 12 Aug 2023 18:29:22 +0000
Message-ID: <248750.patch.98352360c8f3@nixpkgs.nixlore.dev>
In-Reply-To: <248750@nixpkgs.nixlore.dev>
References: <248750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248750/commits/98352360c8f397377104fb4116e50ab47e4a37ac
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xclip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/xclip/default.nix b/pkgs/tools/misc/xclip/default.nix
index 6c5857f1c9a1..7a250671413d 100644
--- a/pkgs/tools/misc/xclip/default.nix
+++ b/pkgs/tools/misc/xclip/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     description = "Tool to access the X clipboard from a console application";
     homepage = "https://github.com/astrand/xclip";
     license = lib.licenses.gpl2;
+    mainProgram = "xclip";
     platforms = lib.platforms.all;
   };
 }
