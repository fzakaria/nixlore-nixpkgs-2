From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] rPackages.{fixest,paxtoolsr}: fix new builds requiring home
Date: Sat, 06 Nov 2021 00:24:28 +0000
Message-ID: <144820.patch.803ae4b5f317@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/803ae4b5f317d8a47648fc81d0135ab5e6103d32
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 264969c8c118..466fb2e62b19 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -804,6 +804,8 @@ let
     "CoTiMA"
     "TBRDist"
     "Rogue"
+    "fixest"
+    "paxtoolsr"
   ];
 
   packagesToSkipCheck = [
