From: "rubyowo" <rubyowo284@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: add meta.mainProgram
Date: Sun, 13 Aug 2023 15:41:41 +0000
Message-ID: <248933.patch.8917a70fde55@nixpkgs.nixlore.dev>
In-Reply-To: <248933@nixpkgs.nixlore.dev>
References: <248933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248933/commits/8917a70fde55c1a86a5ed3f0873fc0432a9b4495
X-GitHub-Login: rei284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wayshot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/wayshot/default.nix b/pkgs/tools/misc/wayshot/default.nix
index d5732385bb1d..82b7631f5bed 100644
--- a/pkgs/tools/misc/wayshot/default.nix
+++ b/pkgs/tools/misc/wayshot/default.nix
@@ -19,5 +19,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.bsd2;
     maintainers = [ maintainers.dit7ya ];
     platforms = platforms.linux;
+    mainProgram = "wayshot";
   };
 }
