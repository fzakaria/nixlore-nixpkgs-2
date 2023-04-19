From: "Camille M" <camillemondon@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/office/zotero-dev/default.nix
Date: Wed, 19 Apr 2023 12:11:53 +0000
Message-ID: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
In-Reply-To: <227053@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053/commits/64a9f162cfd8a3f04ec3ee33e64cd34364717128
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/zotero-dev/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
index 71d352e9b657..a6db76d54764 100644
--- a/pkgs/applications/office/zotero-dev/default.nix
+++ b/pkgs/applications/office/zotero-dev/default.nix
@@ -340,11 +340,9 @@ let
     startupWMClass = pname;
     mimeTypes = [ "x-scheme-handler/zotero" "text/plain" ];
     terminal = false;
-    actions = {
-      profile-manager-window = {
-        name = "Profile Manager";
-        exec = "${pname} -P";
-      };
+    actions.profile-manager-window = {
+      name = "Profile Manager";
+      exec = "${pname} -P";
     };
   };
 in
