From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] rPackages.OmnipathR: fix build
Date: Tue, 12 Oct 2021 03:24:00 +0000
Message-ID: <141317.patch.e6bf94c61546@nixpkgs.nixlore.dev>
In-Reply-To: <141317@nixpkgs.nixlore.dev>
References: <141317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141317/commits/e6bf94c61546111bb60aa56a549ea4a4d05eca22
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2e5c5b354d3e..851fe1a13661 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -704,6 +704,7 @@ let
   ];
 
   packagesRequiringHome = [
+    "OmnipathR"
   ];
 
   packagesToSkipCheck = [
