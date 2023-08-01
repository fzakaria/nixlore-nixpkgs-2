From: "andr-ec" <andre@carrera.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nhost: fix formatting and organization
Date: Tue, 01 Aug 2023 06:53:31 +0000
Message-ID: <246506.patch.700541e37ebb@nixpkgs.nixlore.dev>
In-Reply-To: <246506@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506/commits/700541e37ebb995514d960309c114e54cfb036b0
X-GitHub-Login: andr-ec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 12 ++++++------
 pkgs/development/web/nhost/default.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0e3752f8bd8b..dcd0d5ee83e2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -965,18 +965,18 @@
     githubId = 638836;
     name = "Andreas Rammhold";
   };
-  andr-ec = {
-    email = "andre.gh@carrera.red";
-    github = "andr-ec";
-    githubId = 16169185;
-    name = "Andre Carrera";
-  };
   andreasfelix = {
     email = "fandreas@physik.hu-berlin.de";
     github = "andreasfelix";
     githubId = 24651767;
     name = "Felix Andreas";
   };
+  andr-ec = {
+    email = "andre.gh@carrera.red";
+    github = "andr-ec";
+    githubId = 16169185;
+    name = "Andre Carrera";
+  };
   andres = {
     email = "ksnixos@andres-loeh.de";
     github = "kosmikus";
diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
index f95aeb60db92..7c7fb36aa4f6 100644
--- a/pkgs/development/web/nhost/default.nix
+++ b/pkgs/development/web/nhost/default.nix
@@ -27,4 +27,4 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ andr-ec ];
   };
-}
\ No newline at end of file
+}
