From: "Luo Chen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/zs/zsh-histdb/package.nix
Date: Tue, 12 Sep 2023 04:18:12 +0000
Message-ID: <254662.patch.05231ef93ffb@nixpkgs.nixlore.dev>
In-Reply-To: <254662@nixpkgs.nixlore.dev>
References: <254662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254662/commits/05231ef93ffb7dc06b754b5a11771a6e55e7956d
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/zs/zsh-histdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
index 7604779aea39..52c23cfdb8a6 100644
--- a/pkgs/by-name/zs/zsh-histdb/package.nix
+++ b/pkgs/by-name/zs/zsh-histdb/package.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "A slightly better history for zsh";
+    description = "Slightly better history for zsh";
     homepage = "https://github.com/larkery/zsh-histdb";
     license = licenses.mit;
     maintainers = with maintainers; [ luochen1990 ];
