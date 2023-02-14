From: "Carlos Garcia Ortiz karliatto" <yo@carlosgo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_23: init at 23.0.0
Date: Tue, 14 Feb 2023 15:34:56 +0000
Message-ID: <216324.patch.3e4e45ecc22a@nixpkgs.nixlore.dev>
In-Reply-To: <216324@nixpkgs.nixlore.dev>
References: <216324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216324/commits/3e4e45ecc22a9b4c60220c086910fae5986ab5d7
X-GitHub-Login: karliatto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/default.nix | 12 +++++++++++-
 pkgs/top-level/all-packages.nix             |  3 ++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
index 717f66b4ccf6..6f1ca0317c49 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -24,7 +24,7 @@ let
 in
 rec {
 
-  electron = electron_22;
+  electron = electron_23;
 
   electron_9 = mkElectron "9.4.4" {
     x86_64-linux = "781d6ca834d415c71078e1c2c198faba926d6fce19e31448bbf4450869135450";
@@ -159,4 +159,14 @@ rec {
     aarch64-darwin = "4ebf838308e93ad9956f3ce3a14b8d41607ffec5cd2054818d0c91b79df101a2";
     headers = "1vydsk4fxk5hlpcs0r1s21gdr1kvxip8qc88ncs5w7ybqg31hzsh";
   };
+
+  electron_23 = mkElectron "23.0.0" {
+    armv7l-linux = "a452c64ecec262f62900156be3c13aa1a4b3ef52210d76c879790b9ac50fbb8f";
+    aarch64-linux = "3cdbb381c6d02eec995c06a302f60936b7f507ddf85bc6fd67d8d8eb894275e8";
+    x86_64-linux = "a0142b1fe160cb7fd105044724fd7781e20cfa223c3ac29216fd074a415324b9";
+    x86_64-darwin = "0dbc16583fd87d902d3fc5196e0e9f5c86a145d2940cfae19707dcf253c7d453";
+    aarch64-darwin = "125aaf1f1369788afbc80babcd438d4da4806c8d8b7d7a23420026f0caf5590a";
+    headers = "0nbc47mzns652aansnwlprwryay3z3qhlnfpv93jx14qcz98vvbp";
+  };
+
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87f6a6d595df..c116de9ac989 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17099,7 +17099,8 @@ with pkgs;
     electron_19
     electron_20
     electron_21
-    electron_22;
+    electron_22
+    electron_23;
 
   autobuild = callPackage ../development/tools/misc/autobuild { };
 
