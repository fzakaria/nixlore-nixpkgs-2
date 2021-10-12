From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] rPackages.x13binary: mark broken
Date: Tue, 12 Oct 2021 03:24:02 +0000
Message-ID: <141317.patch.07bf8a26b75e@nixpkgs.nixlore.dev>
In-Reply-To: <141317@nixpkgs.nixlore.dev>
References: <141317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141317/commits/07bf8a26b75e8e4fe6510b3a1899fccd52ab5d06
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 898338ec6f3a..97aa29a6ee8b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -718,6 +718,7 @@ let
   brokenPackages = [
     "rgl"
     "NetLogoR"
+    "x13binary"
   ];
 
   otherOverrides = old: new: {
