From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ligo: 0.53.0 -> 0.54.0
Date: Mon, 24 Oct 2022 07:56:55 +0000
Message-ID: <197508.patch.f8cad893d014@nixpkgs.nixlore.dev>
In-Reply-To: <197508@nixpkgs.nixlore.dev>
References: <197508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197508/commits/f8cad893d014d49c154677097d292be911297407
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 5fb879b21f02..0858711c9033 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -9,12 +9,12 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.53.0";
+  version = "0.54.0";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "sha256-WNiN9UrwXCwfxWnR5oPm9sGWelQCpooCXh43T2QaOnI=";
+    sha256 = "sha256-Iq72gDaS05yhxAYjIUrqiCwBkx5aWbVpYPcQlgojhNU=";
     fetchSubmodules = true;
   };
 
@@ -78,6 +78,7 @@ ocamlPackages.buildDunePackage rec {
     ipaddr
     bls12-381
     bls12-381-legacy
+    bls12-381-signature
     ptime
     mtime
     lwt_log
