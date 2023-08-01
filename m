From: "andr-ec" <andre@carrera.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nhost: fix formatting issues
Date: Tue, 01 Aug 2023 06:53:30 +0000
Message-ID: <246506.patch.f34023d3c093@nixpkgs.nixlore.dev>
In-Reply-To: <246506@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506/commits/f34023d3c0935fb058bb093f2bbe61bb4f5c8c05
X-GitHub-Login: andr-ec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/development/web/nhost/default.nix | 5 +++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 256e74ed49a0..0e3752f8bd8b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -965,6 +965,12 @@
     githubId = 638836;
     name = "Andreas Rammhold";
   };
+  andr-ec = {
+    email = "andre.gh@carrera.red";
+    github = "andr-ec";
+    githubId = 16169185;
+    name = "Andre Carrera";
+  };
   andreasfelix = {
     email = "fandreas@physik.hu-berlin.de";
     github = "andreasfelix";
diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
index 8d7d9c48b834..f95aeb60db92 100644
--- a/pkgs/development/web/nhost/default.nix
+++ b/pkgs/development/web/nhost/default.nix
@@ -1,4 +1,5 @@
-{ buildGoModule
+{ 
+  buildGoModule
 , fetchFromGitHub
 , lib
 }:
@@ -21,7 +22,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    description = "The Nhost CLI is used to get a local development environment.";
+    description = "The Nhost CLI is used to get a local development environment";
     homepage = "https://github.com/nhost/cli";
     license = licenses.mit;
     maintainers = with maintainers; [ andr-ec ];
