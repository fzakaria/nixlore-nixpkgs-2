From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mktorrent: specify platforms
Date: Thu, 28 Jul 2022 02:16:04 +0000
Message-ID: <183179.patch.b4dbf0044fbf@nixpkgs.nixlore.dev>
In-Reply-To: <183179@nixpkgs.nixlore.dev>
References: <183179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183179/commits/b4dbf0044fbf89214066e25f745063064bc2d01b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5efc4779d2bac52c245af8671fc26704197471d)
---
 pkgs/tools/misc/mktorrent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/mktorrent/default.nix b/pkgs/tools/misc/mktorrent/default.nix
index 2f168bacbc95..5efb3c5b307f 100644
--- a/pkgs/tools/misc/mktorrent/default.nix
+++ b/pkgs/tools/misc/mktorrent/default.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/pobrn/mktorrent/wiki";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ Profpatsch ];
+    platforms = platforms.all;
   };
 }
