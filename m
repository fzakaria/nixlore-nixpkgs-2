From: "Jason Miller" <jason@milr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/etesync-dav/default.nix
Date: Tue, 21 Jun 2022 05:19:20 +0000
Message-ID: <178402.patch.ef9dcb413494@nixpkgs.nixlore.dev>
In-Reply-To: <178402@nixpkgs.nixlore.dev>
References: <178402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178402/commits/ef9dcb413494cf6445c12f8c8178d74a814b7b68
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about doCheck

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/etesync-dav/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 987d8fcaed91..48f8fab911f4 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -13,7 +13,7 @@ let
           inherit version;
           sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
         };
-        checkPhase = ":";
+        doCheck = false;
         disabledTests = [
           "test_outside_request"
         ];
