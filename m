From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/68] ocamlPackages.letsencrypt-app: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:27 +0000
Message-ID: <184394.patch.cf981ce7b137@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/cf981ce7b137be0ab8a429f1d5427da983437b67
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/letsencrypt/app.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/letsencrypt/app.nix b/pkgs/development/ocaml-modules/letsencrypt/app.nix
index 1f6cc6e2b103..09b76db6e519 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/app.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/app.nix
@@ -2,7 +2,7 @@
 , buildDunePackage
 , letsencrypt
 , letsencrypt-dns
-, cmdliner
+, cmdliner_1_1
 , cohttp-lwt-unix
 , logs
 , fmt
@@ -28,7 +28,7 @@ buildDunePackage {
   buildInputs = [
     letsencrypt
     letsencrypt-dns
-    cmdliner
+    cmdliner_1_1
     cohttp-lwt-unix
     logs
     fmt
