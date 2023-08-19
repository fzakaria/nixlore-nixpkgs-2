From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] etlegacy: add `meta.longDescription`
Date: Sat, 19 Aug 2023 20:37:05 +0000
Message-ID: <250249.patch.bc586df93d44@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/bc586df93d44ce2a672e2afb3ea60f67a62ddf39
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index e3fea938d43b..cf22db9024d9 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -124,6 +124,11 @@ in
       homepage = "https://etlegacy.com";
       platforms = ["i686-linux" "x86_64-linux"];
       license = [licenses.gpl3 licenses.cc-by-nc-sa-30];
+      longDescription = ''
+        ET: Legacy, an open source project fully compatible client and server
+        for the popular online FPS game Wolfenstein: Enemy Territory - whose
+        gameplay is still considered unmatched by many, despite its great age.
+      '';
       mainProgram = "etl";
       maintainers = with maintainers; [ashleyghooper drupol];
     };
