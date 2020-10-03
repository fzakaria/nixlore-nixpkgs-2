From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php.extensions.maxminddb: 1.6.0 -> 1.7.0
Date: Sat, 03 Oct 2020 06:31:42 +0000
Message-ID: <99442.patch.b560e8984839@nixpkgs.nixlore.dev>
In-Reply-To: <99442@nixpkgs.nixlore.dev>
References: <99442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99442/commits/b560e89848399083d38f12ee6e9cd8f97eaaf339
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 59edef683f53..8f052ee87b8c 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -521,13 +521,13 @@ in
 
     maxminddb = buildPecl rec {
       pname = "maxminddb";
-      version = "1.6.0";
+      version = "1.7.0";
 
       src = pkgs.fetchFromGitHub {
         owner = "maxmind";
         repo = "MaxMind-DB-Reader-php";
         rev = "v${version}";
-        sha256 = "0sa943ij9pgz55aik93lllb8lh063bvr66ibn77p3y3p41vdiabz";
+        sha256 = "16msc9s15y43lxw89kj51aldlkd57dc8gms199i51jc984b68ljc";
       };
 
       buildInputs = [ pkgs.libmaxminddb ];
