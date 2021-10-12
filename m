From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] rPackages.NetLogoR: mark as broken
Date: Tue, 12 Oct 2021 03:23:59 +0000
Message-ID: <141317.patch.7f9e8c1d424c@nixpkgs.nixlore.dev>
In-Reply-To: <141317@nixpkgs.nixlore.dev>
References: <141317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141317/commits/7f9e8c1d424c2032168f2014c77a0bc6e30025db
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index fb4e0a66fd49..2e5c5b354d3e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -715,6 +715,7 @@ let
   # Packages which cannot be installed due to lack of dependencies or other reasons.
   brokenPackages = [
     "rgl"
+    "NetLogoR"
   ];
 
   otherOverrides = old: new: {
