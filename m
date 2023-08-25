From: "Ludovico Piero" <ludovicopiero@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eza: add meta.mainProgram
Date: Fri, 25 Aug 2023 10:08:41 +0000
Message-ID: <251340.patch.ae12566ecd4d@nixpkgs.nixlore.dev>
In-Reply-To: <251340@nixpkgs.nixlore.dev>
References: <251340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251340/commits/ae12566ecd4db580ebcd55d6fe2439e2c96db02f
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/eza/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
index 8ee47ac4cd70e..7eeb4e9cbab72 100644
--- a/pkgs/tools/misc/eza/default.nix
+++ b/pkgs/tools/misc/eza/default.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://github.com/eza-community/eza";
     license = licenses.mit;
+    mainProgram = "eza";
     maintainers = with maintainers; [ cafkafk ];
   };
 }
