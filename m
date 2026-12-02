From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20261116.0 -> 20261207.4
Date: Wed, 02 Dec 2026 07:11:56 +0000
Message-ID: <596457.patch.163a226012d0@nixpkgs.nixlore.dev>
In-Reply-To: <596457@nixpkgs.nixlore.dev>
References: <596457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596457/commits/163a226012d0e5656457f574d032022cf978f742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index a393729a829c..088c36f91c6a 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20261116.0";
+  version = "20261207.4";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "3eadbee7083407d44e0a12b94a9fdf4e59293f93";
-    hash = "sha256-Box8bmhxjiRCIWh5/OBCljNd0/j+nVU48D+kFQAn4VU=";
+    rev = "dc9e2b7582b3cbebd6a7752c0adafb2d9cf0628d";
+    hash = "sha256-xOvAGagncBAEXZxTuHin8Dh8pknT8Q54DHKy6E45daY=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
@@ -31,7 +31,7 @@ buildGoModule {
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
   '';
 
-  vendorHash = "sha256-TOKSscirbx+/17LYfDdNfoDS8E6aTLMbNAD0lMlqkn8=";
+  vendorHash = "sha256-MmcRWoZqJiXMOlDpFAW1uQgiXtHAxJCjdlkJ9lPp9qg=";
 
   nativeBuildInputs = [ makeWrapper ];
 
