From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] rPackages.rgl: mark as broken
Date: Wed, 20 Oct 2021 10:49:47 +0000
Message-ID: <142333.patch.5e49d8461a30@nixpkgs.nixlore.dev>
In-Reply-To: <142333@nixpkgs.nixlore.dev>
References: <142333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142333/commits/5e49d8461a30486a15d34b9beea3375a88b14e33
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 65082832ce39..4be100fb6507 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -714,6 +714,7 @@ let
 
   # Packages which cannot be installed due to lack of dependencies or other reasons.
   brokenPackages = [
+    "rgl"
   ];
 
   otherOverrides = old: new: {
