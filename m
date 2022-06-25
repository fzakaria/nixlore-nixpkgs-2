From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fetch tarball from web.archive.org
Date: Sat, 25 Jun 2022 22:39:23 +0000
Message-ID: <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
In-Reply-To: <179112@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112/commits/fab54f268a8b0a966a9e07b2d453df529aacbcd5
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/banana-accounting/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
index 8cf061c8c33d..555b2a2aad2c 100644
--- a/pkgs/applications/office/banana-accounting/default.nix
+++ b/pkgs/applications/office/banana-accounting/default.nix
@@ -16,11 +16,11 @@ stdenv.mkDerivation {
   version = "10.0.12";
 
   srcs = fetchurl {
-    url = "https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";
+    url = "https://web.archive.org/web/20220821013214/https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";
     hash = "sha256-Xs7K/Z6qM1fKKfYMkwAGznNR0Kt/gY7qTr8ZOriIdYw=";
   };
 
-  sourceRoot = "./";
+  sourceRoot = ".";
 
   dontConfigure = true;
   dontBuild = true;
