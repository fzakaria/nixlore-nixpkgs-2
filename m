From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update pkgs/tools/networking/ndn-tools/default.nix
Date: Sun, 31 Oct 2021 17:19:43 +0000
Message-ID: <144012.patch.567269f6bded@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012/commits/567269f6bdedf46fbf847bb1928bd06a45e919ed
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/ndn-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
index 97478087686b..66f3d06652fe 100644
--- a/pkgs/tools/networking/ndn-tools/default.nix
+++ b/pkgs/tools/networking/ndn-tools/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     homepage = "http://named-data.net/";
     description = "Named Data Neworking (NDN) Essential Tools";
     license = licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ bertof ];
   };
 }
