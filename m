From: "Tomas Drtina" <tm.drtina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.dm-tree: unpin abseil-cpp
Date: Thu, 11 May 2023 12:59:42 +0000
Message-ID: <231286.patch.f69cdc79a265@nixpkgs.nixlore.dev>
In-Reply-To: <231286@nixpkgs.nixlore.dev>
References: <231286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231286/commits/f69cdc79a265e745d2389616a1f565c156954a2a
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b55474ea2435..0e94974c0c95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2920,7 +2920,7 @@ self: super: with self; {
   dm-sonnet = callPackage ../development/python-modules/dm-sonnet { };
 
   dm-tree = callPackage ../development/python-modules/dm-tree {
-    abseil-cpp = pkgs.abseil-cpp_202103.override {
+    abseil-cpp = pkgs.abseil-cpp.override {
       cxxStandard = "14";
     };
   };
