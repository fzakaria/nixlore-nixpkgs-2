From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ardour: clarify gpl2 license with gpl2Plus
Date: Thu, 04 Mar 2021 18:40:12 +0000
Message-ID: <115121.patch.070334a512ec@nixpkgs.nixlore.dev>
In-Reply-To: <115121@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121/commits/070334a512ec1da9d1c260721894c4f779b0400a
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ardour/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index 570074be0b15..b66432640710 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -183,7 +183,7 @@ stdenv.mkDerivation rec {
       https://community.ardour.org/donate
     '';
     homepage = "https://ardour.org/";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ goibhniu magnetophon mitchmindtree ];
   };
