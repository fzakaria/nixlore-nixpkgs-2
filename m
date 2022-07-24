From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mktorrent: add winter as maintainer
Date: Sun, 24 Jul 2022 03:53:22 +0000
Message-ID: <182657.patch.93e4d695fedf@nixpkgs.nixlore.dev>
In-Reply-To: <182657@nixpkgs.nixlore.dev>
References: <182657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182657/commits/93e4d695fedf9ad4950fb55781aa88c1f40b9ad9
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
