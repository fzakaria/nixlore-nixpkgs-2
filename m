From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jucipp: 1.2.3 -> 1.4.4
Date: Wed, 11 Jan 2023 06:21:06 +0000
Message-ID: <210160.patch.0a332975cf5e@nixpkgs.nixlore.dev>
In-Reply-To: <210160@nixpkgs.nixlore.dev>
References: <210160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210160/commits/0a332975cf5e16a2648d436a36dcea99b17af1f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jucipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jucipp/default.nix b/pkgs/applications/editors/jucipp/default.nix
index b06c93c10340..299b955593a5 100644
--- a/pkgs/applications/editors/jucipp/default.nix
+++ b/pkgs/applications/editors/jucipp/default.nix
@@ -7,7 +7,7 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "juicipp";
-  version = "1.2.3";
+  version = "1.4.4";
 
   meta = {
     homepage = "https://github.com/cppit/jucipp";
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     url = "https://github.com/cppit/jucipp.git";
     rev = "refs/tags/v${version}";
     deepClone = true;
-    sha256 = "0xp6ijnrggskjrvscp204bmdpz48l5a8nxr9abp17wni6akb5wiq";
+    sha256 = "sha256-gjYpv5Qt3KLZmw5YfS4IjSQFRMYXoF3ZU5o4IE4tf8w=";
   };
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook cmake ];
