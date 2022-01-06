From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update meta section
Date: Thu, 06 Jan 2022 17:32:37 +0000
Message-ID: <153749.patch.0ffd33310da7@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749/commits/0ffd33310da781dc17063c3cf7cec3ab4d9c1569
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nocodb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/nocodb/default.nix b/pkgs/servers/web-apps/nocodb/default.nix
index c397f0abb9da..96223d633359 100644
--- a/pkgs/servers/web-apps/nocodb/default.nix
+++ b/pkgs/servers/web-apps/nocodb/default.nix
@@ -29,10 +29,10 @@ let
     '';
 
     meta = with lib; {
-      description = "Online collaborative whiteboard that is simple, free, easy to use and to deploy";
+      description = "Open Source Airtable Alternative";
       license = licenses.agpl3Plus;
-      homepage = "https://github.com/lovasoa/nocodb";
-      maintainers = with maintainers; [ iblech ];
+      homepage = "https://nocodb.com";
+      maintainers = with maintainers; [ onny ];
       platforms = platforms.unix;
     };
   };
