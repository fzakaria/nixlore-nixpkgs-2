From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: 10.2.0 -> 10.3.0
Date: Sat, 09 Jul 2022 02:08:53 +0000
Message-ID: <180802.patch.7c086eac13b3@nixpkgs.nixlore.dev>
In-Reply-To: <180802@nixpkgs.nixlore.dev>
References: <180802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180802/commits/7c086eac13b338256513e116c4a37357354402a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index 97d47c922311..e38b59b933f5 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cypress";
-  version = "10.2.0";
+  version = "10.3.0";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${version}/linux-x64/cypress.zip";
-    sha256 = "y34EnCoAmV9ib72LpT7D0eUxP1h80h+rKqvrn9TfsQg=";
+    sha256 = "stwTKHDdA3qVgLOK/MkHdDuDn+YfK/Wdt3xmz1cTrmw=";
   };
 
   # don't remove runtime deps
