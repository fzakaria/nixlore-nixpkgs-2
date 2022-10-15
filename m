From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruler: update license detail
Date: Sat, 15 Oct 2022 07:50:51 +0000
Message-ID: <196099.patch.79cf7a94d2bc@nixpkgs.nixlore.dev>
In-Reply-To: <196099@nixpkgs.nixlore.dev>
References: <196099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196099/commits/79cf7a94d2bccb36cf9541948ac7b29ffb206f26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ruler/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ruler/default.nix b/pkgs/tools/security/ruler/default.nix
index 2a42a3de2813..b6505533aa82 100644
--- a/pkgs/tools/security/ruler/default.nix
+++ b/pkgs/tools/security/ruler/default.nix
@@ -20,9 +20,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool to abuse Exchange services";
     homepage = "https://github.com/sensepost/ruler";
-    # Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International Public License
-    # https://github.com/sensepost/ruler/blob/master/LICENSE
-    license = with licenses; [ unfree ];
+    license = with licenses; [ cc-by-nc-40 ];
     maintainers = with maintainers; [ fab ];
   };
 }
