From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mktorrent: add winter as maintainer
Date: Thu, 28 Jul 2022 02:16:05 +0000
Message-ID: <183179.patch.0b384c1fce7a@nixpkgs.nixlore.dev>
In-Reply-To: <183179@nixpkgs.nixlore.dev>
References: <183179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183179/commits/0b384c1fce7a8e302e32f2d4f9d842e85eac2f75
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93e4d695fedf9ad4950fb55781aa88c1f40b9ad9)
---
 pkgs/tools/misc/mktorrent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mktorrent/default.nix b/pkgs/tools/misc/mktorrent/default.nix
index 5efb3c5b307f..36aee2034c87 100644
--- a/pkgs/tools/misc/mktorrent/default.nix
+++ b/pkgs/tools/misc/mktorrent/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "Command line utility to create BitTorrent metainfo files";
     homepage = "https://github.com/pobrn/mktorrent/wiki";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ Profpatsch ];
+    maintainers = with maintainers; [ Profpatsch winter ];
     platforms = platforms.all;
   };
 }
