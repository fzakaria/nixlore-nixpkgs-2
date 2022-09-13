From: "Albin Parou" <fumesover@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/applications/misc/restish/default.nix
Date: Tue, 13 Sep 2022 17:24:42 +0000
Message-ID: <191094.patch.e5cf846bc2e8@nixpkgs.nixlore.dev>
In-Reply-To: <191094@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094/commits/e5cf846bc2e8ddef8e72373186fb12e8e04113bd
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/restish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
index c80b3740d4d6..80782c0cbc6e 100644
--- a/pkgs/applications/misc/restish/default.nix
+++ b/pkgs/applications/misc/restish/default.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     homepage = "https://rest.sh/";
     license = licenses.mit;
     maintainers = with maintainers; [ fumesover ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
   };
 }
