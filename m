From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plog: 1.1.9 -> 1.1.10
Date: Wed, 30 Aug 2023 16:06:06 +0000
Message-ID: <252373.patch.8028a9ffba57@nixpkgs.nixlore.dev>
In-Reply-To: <252373@nixpkgs.nixlore.dev>
References: <252373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252373/commits/8028a9ffba57c817f0c612502657c656d0518ae6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/plog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/plog/default.nix b/pkgs/development/libraries/plog/default.nix
index 789502283b7f8..45b0fa49a1ab5 100644
--- a/pkgs/development/libraries/plog/default.nix
+++ b/pkgs/development/libraries/plog/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "plog";
-  version = "1.1.9";
+  version = "1.1.10";
 
   outputs = [ "out" "dev" ];
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "SergiusTheBest";
     repo = pname;
     rev = version;
-    hash = "sha256-CARTr1EEqXNJtp6XwHhr7aiRBiYR0cClzexpNCMaQJc=";
+    hash = "sha256-NZphrg9OB1FTY2ifu76AXeCyGwW2a2BkxMGjZPf4uM8=";
   };
 
   strictDeps = true;
