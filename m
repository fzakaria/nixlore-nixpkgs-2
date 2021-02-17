From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Wed, 17 Feb 2021 03:32:23 +0000
Message-ID: <113360.patch.2e06054e81bf@nixpkgs.nixlore.dev>
In-Reply-To: <113360@nixpkgs.nixlore.dev>
References: <113360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113360/commits/2e06054e81bf48de13662ce9e1aa23ed4ce25192
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/inform6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/inform6/default.nix b/pkgs/development/compilers/inform6/default.nix
index bbb679dd838b..5a622db10f0c 100644
--- a/pkgs/development/compilers/inform6/default.nix
+++ b/pkgs/development/compilers/inform6/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "DavidGriffith";
     repo = "inform6unix";
     rev = version;
-    hash = "1mfgr9vzm7nwxnh13hfpvpyc9dbzi9a4sfi1b4wypqc2rb5q7n6r";
+    sha256 = "1mfgr9vzm7nwxnh13hfpvpyc9dbzi9a4sfi1b4wypqc2rb5q7n6r";
   };
 
   buildInputs = [ perl ];
