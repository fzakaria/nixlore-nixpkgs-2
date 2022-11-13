From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] couchdb3: erlang R22 -> R24
Date: Sun, 13 Nov 2022 01:38:37 +0000
Message-ID: <200963.patch.6556c14ed101@nixpkgs.nixlore.dev>
In-Reply-To: <200963@nixpkgs.nixlore.dev>
References: <200963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200963/commits/6556c14ed10145943a0ccf9fd3aa1a9265516a3c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bf2278910d0..ff02eb9726cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23545,7 +23545,7 @@ with pkgs;
   codeowners = callPackage ../development/tools/codeowners { };
 
   couchdb3 = callPackage ../servers/http/couchdb/3.nix {
-    erlang = buildPackages.erlangR22;
+    erlang = buildPackages.erlangR24;
   };
 
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
