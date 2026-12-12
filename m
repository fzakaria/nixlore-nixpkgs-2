From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gvisor: 20261116.0 -> 20261123.2
Date: Sat, 12 Dec 2026 22:49:48 +0000
Message-ID: <601572.patch.adac90ef3208@nixpkgs.nixlore.dev>
In-Reply-To: <601572@nixpkgs.nixlore.dev>
References: <601572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601572/commits/adac90ef3208ffe3765f7ab1163437c90155fd04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
(cherry picked from commit b5efacc6d3f80fbb8f113e1bd89a2620ff327003)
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
 
