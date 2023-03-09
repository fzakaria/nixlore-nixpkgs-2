From: "Laurenz Foglia" <lerrrtaste@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlykey: 5.3.4 -> 5.3.6
Date: Thu, 09 Mar 2023 14:06:06 +0000
Message-ID: <220338.patch.fa506e772e83@nixpkgs.nixlore.dev>
In-Reply-To: <220338@nixpkgs.nixlore.dev>
References: <220338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220338/commits/fa506e772e830840bb4586fe970386f1ed0a6f4d
X-GitHub-Login: Lerrrtaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/onlykey/node-packages.nix | 8 ++++----
 pkgs/tools/security/onlykey/package.json      | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/onlykey/node-packages.nix b/pkgs/tools/security/onlykey/node-packages.nix
index e5febc9d659a..8620b9c7344b 100644
--- a/pkgs/tools/security/onlykey/node-packages.nix
+++ b/pkgs/tools/security/onlykey/node-packages.nix
@@ -5956,14 +5956,14 @@ let
   };
 in
 {
-  "onlykey-git+https://github.com/trustcrypto/OnlyKey-App.git#v5.3.4" = nodeEnv.buildNodePackage {
+  "onlykey-git+https://github.com/trustcrypto/OnlyKey-App.git#v5.3.6" = nodeEnv.buildNodePackage {
     name = "OnlyKey";
     packageName = "OnlyKey";
-    version = "5.3.4";
+    version = "5.3.6";
     src = fetchgit {
       url = "https://github.com/trustcrypto/OnlyKey-App.git";
-      rev = "da67e5088514c919a3a0a885ed68ca19a904da13";
-      sha256 = "9e3f434932483a8709227ce6b51a746f38a647b53ef6b1ee5b85b68855c412a7";
+      rev = "14bb83ff780608adc8e4f9a5b4867378e1d66a84";
+      sha256 = "sha256-aq7IrqT73L9uUdEqA7kUEby5fxHr8Mcwe29skE2M/GQ=";
     };
     dependencies = [
       sources."@babel/code-frame-7.16.7"
diff --git a/pkgs/tools/security/onlykey/package.json b/pkgs/tools/security/onlykey/package.json
index da48ed4218ad..7c6a91f0acd2 100644
--- a/pkgs/tools/security/onlykey/package.json
+++ b/pkgs/tools/security/onlykey/package.json
@@ -1,3 +1,3 @@
 [
-  {"onlykey": "git+https://github.com/trustcrypto/OnlyKey-App.git#v5.3.4"}
+  {"onlykey": "git+https://github.com/trustcrypto/OnlyKey-App.git#v5.3.6"}
 ]
