From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] comma: add marsam to maintainers
Date: Fri, 25 Nov 2022 16:49:01 +0000
Message-ID: <202878.patch.9eb4186cbc82@nixpkgs.nixlore.dev>
In-Reply-To: <202878@nixpkgs.nixlore.dev>
References: <202878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202878/commits/9eb4186cbc824d996a13f043fe3fe13bd5b051a5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8183079716e67518a8fc62f701f280924374bf67)
---
 pkgs/tools/package-management/comma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/comma/default.nix b/pkgs/tools/package-management/comma/default.nix
index 1e8bd0afd327..d46db680c88f 100644
--- a/pkgs/tools/package-management/comma/default.nix
+++ b/pkgs/tools/package-management/comma/default.nix
@@ -37,6 +37,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/nix-community/comma";
     description = "Runs programs without installing them";
     license = licenses.mit;
-    maintainers = with maintainers; [ Enzime artturin ];
+    maintainers = with maintainers; [ Enzime artturin marsam ];
   };
 }
