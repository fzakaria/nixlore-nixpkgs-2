From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-motion: add meta.mainProgram
Date: Mon, 02 May 2022 18:25:26 +0000
Message-ID: <171298.patch.2fae5dc4cea5@nixpkgs.nixlore.dev>
In-Reply-To: <171298@nixpkgs.nixlore.dev>
References: <171298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171298/commits/2fae5dc4cea517b30e79c02e2e9eb6503f7d40f1
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-motion/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/go-motion/default.nix b/pkgs/development/tools/go-motion/default.nix
index 5004afc28e35..51aae790b0f3 100644
--- a/pkgs/development/tools/go-motion/default.nix
+++ b/pkgs/development/tools/go-motion/default.nix
@@ -32,6 +32,7 @@ buildGoPackage rec {
     homepage = "https://github.com/fatih/motion";
     license = licenses.bsd3;
     maintainers = with maintainers; [ kalbasit ];
+    mainProgram = "motion";
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
