From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zdelta: Add description
Date: Sun, 04 Jun 2023 15:17:49 +0000
Message-ID: <235941.patch.0303b54d76db@nixpkgs.nixlore.dev>
In-Reply-To: <235941@nixpkgs.nixlore.dev>
References: <235941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235941/commits/0303b54d76db09ca1e76475ef3dc8b3017ab879e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zdelta/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/compression/zdelta/default.nix b/pkgs/tools/compression/zdelta/default.nix
index b30a43f33c13..21f81f17d067 100644
--- a/pkgs/tools/compression/zdelta/default.nix
+++ b/pkgs/tools/compression/zdelta/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    description = "zdelta is a general purpose lossless delta compression library developed at Polytechnic University";
     homepage = "https://web.archive.org/web/20160316212948/http://cis.poly.edu/zdelta/";
     platforms = platforms.all;
     license = licenses.zlib;
