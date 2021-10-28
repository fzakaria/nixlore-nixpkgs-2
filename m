From: "jacobi petrucciani" <jacobi.petrucciani@medable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages.concurrently: init at 6.3.0
Date: Thu, 28 Oct 2021 19:03:26 +0000
Message-ID: <143447.patch.27fdfb2a4b0d@nixpkgs.nixlore.dev>
In-Reply-To: <143447@nixpkgs.nixlore.dev>
References: <143447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143447/commits/27fdfb2a4b0db675ee93b239a755878099ceeb68
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 pkgs/top-level/all-packages.nix                   | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 22c53d348825..5c8617f0da1c 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -79,6 +79,7 @@
 , "code-theme-converter"
 , "coffee-script"
 , "coinmon"
+, "concurrently"
 , "configurable-http-proxy"
 , "conventional-changelog-cli"
 , "cordova"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e306a5faa0b5..deead630a25a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1467,6 +1467,8 @@ with pkgs;
 
   inherit (nodePackages) bitwarden-cli;
 
+  inherit (nodePackages) concurrently;
+
   inherit (nodePackages) hyperspace-cli;
 
   bklk = callPackage ../applications/misc/bklk { };
