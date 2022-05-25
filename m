From: "Noah Snelson" <noahsnelson@ip-192-168-1-144.ec2.internal>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add nsnelson to maintainers and selectdefaultapplication
Date: Wed, 25 May 2022 00:12:31 +0000
Message-ID: <174354.patch.a3c07319800c@nixpkgs.nixlore.dev>
In-Reply-To: <174354@nixpkgs.nixlore.dev>
References: <174354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174354/commits/a3c07319800c10acc65240e835c401d21d794cec
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 pkgs/applications/misc/selectdefaultapplication/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cde1edad6a50..09e58354b799 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9416,6 +9416,12 @@
     githubId = 20391;
     name = "Nahum Shalman";
   };
+  nsnelson = {
+    email = "noah.snelson@protonmail.com";
+    github = "peeley";
+    githubId = 30942198;
+    name = "Noah Snelson";
+  };
   nthorne = {
     email = "notrupertthorne@gmail.com";
     github = "nthorne";
diff --git a/pkgs/applications/misc/selectdefaultapplication/default.nix b/pkgs/applications/misc/selectdefaultapplication/default.nix
index 324e0d4cb28a..39470d2b0edd 100644
--- a/pkgs/applications/misc/selectdefaultapplication/default.nix
+++ b/pkgs/applications/misc/selectdefaultapplication/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "A very simple application that lets you define default applications on Linux in a sane way";
     homepage = "https://github.com/sandsmark/selectdefaultapplication";
+    maintainers = with maintainers; [ nsnelson ];
     license = licenses.gpl2;
     platforms = platforms.linux;
   };
