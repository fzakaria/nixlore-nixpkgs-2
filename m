From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigerbeetle: 0.18.0 -> 0.18.1
Date: Sat, 12 Dec 2026 23:51:19 +0000
Message-ID: <601601.patch.895fa1b9d8f4@nixpkgs.nixlore.dev>
In-Reply-To: <601601@nixpkgs.nixlore.dev>
References: <601601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601601/commits/895fa1b9d8f47cfa78486249c5eee5eb3ed67f30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 5ce6cd0e7c2e..c5c529bc4e32 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -10,14 +10,14 @@ let
   platform =
     if stdenvNoCC.hostPlatform.isDarwin then "universal-macos" else stdenvNoCC.hostPlatform.system;
   hash = builtins.getAttr platform {
-    "universal-macos" = "sha256-0kHgspDIYNnkHShLJJQkxFJ/aPaiTd6PrXjstgNmdY0=";
-    "x86_64-linux" = "sha256-3qwXYzzCoSyMhF7AXrUQgeHpVKOcRhnTtr+p1NufjHw=";
-    "aarch64-linux" = "sha256-wq+bwGtkzEwTXX7DdVzQz53+ZO2gaB1yjoBr4Q2eE1E=";
+    "universal-macos" = "sha256-hxihOi+u/eBV3v94q0X9coy0YreMp82cqxH6Fng8igs=";
+    "x86_64-linux" = "sha256-N2R2LQtsT5P7DidJDIsWyQoLrW7id8PC8zZ4BN86APk=";
+    "aarch64-linux" = "sha256-uQ18hACcjqLKDny63o1rlreZRY3Pp8njxGFFbbg/nXI=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tigerbeetle";
-  version = "0.18.0";
+  version = "0.18.1";
 
   src = fetchzip {
     url = "https://github.com/tigerbeetle/tigerbeetle/releases/download/${finalAttrs.version}/tigerbeetle-${platform}.zip";
