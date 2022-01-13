From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gprojector: stdenv -> stdenvNoCC
Date: Thu, 13 Jan 2022 20:13:43 +0000
Message-ID: <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
In-Reply-To: <154932@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932/commits/77dfa90e1d66458865b86475b86552d63cad0c47
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gprojector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
index 22db0a58b847..3864058828f4 100644
--- a/pkgs/applications/science/astronomy/gprojector/default.nix
+++ b/pkgs/applications/science/astronomy/gprojector/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ stdenvNoCC
 , lib
 , fetchzip
 , jre
@@ -8,7 +8,7 @@
 , extraJavaArgs ? "-Xms512M -Xmx2000M"
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gprojector";
   version = "3.0.2";
 
