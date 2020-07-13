From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flutterPackages.dev: 1.17.0-dev.5.0 -> 1.20.0-7.1.pre
Date: Mon, 13 Jul 2020 13:28:51 +0000
Message-ID: <93066.patch.907ef53ea624@nixpkgs.nixlore.dev>
In-Reply-To: <93066@nixpkgs.nixlore.dev>
References: <93066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93066/commits/907ef53ea624c0d1714df72add42b90e5fe6d5fe
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index f066b1fd84a2..53efce69f65f 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -23,8 +23,8 @@ in {
   dev = mkFlutter {
     pname = "flutter-dev";
     channel = "dev";
-    version = "1.17.0-dev.5.0";
-    sha256Hash = "0ks2jf2bd42y2jsc91p33r57q7j3m94d8ihkmlxzwi53x1mwp0pk";
+    version = "1.20.0-7.1.pre";
+    sha256Hash = "1si83xgwkfn6fnwb12xk2cl4wm8cf0pf3m3jrg2jy2b5wmdr36kd";
     patches = getPatches ./patches/beta;
   };
 }
