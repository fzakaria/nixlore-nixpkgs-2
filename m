From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-rr: 0.1.3 -> temp-disable-filters
Date: Fri, 27 Aug 2021 19:10:01 +0000
Message-ID: <135951.patch.4935e3c2546f@nixpkgs.nixlore.dev>
In-Reply-To: <135951@nixpkgs.nixlore.dev>
References: <135951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135951/commits/4935e3c2546f015380d3c012694510f1f36702f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-rr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-rr/default.nix b/pkgs/development/tools/rust/cargo-rr/default.nix
index 47d58e9b92ac..adf8bcf35acb 100644
--- a/pkgs/development/tools/rust/cargo-rr/default.nix
+++ b/pkgs/development/tools/rust/cargo-rr/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-rr";
-  version = "0.1.3";
+  version = "temp-disable-filters";
 
   src = fetchFromGitHub {
     owner = "danielzfranklin";
     repo = pname;
     rev = version;
-    sha256 = "01m8fdz9as2fxnzs9csvbc76qxzbb98a66dh7w4a5q855v38g0zy";
+    sha256 = "sha256-7ln7D6KUrUJV0lBPb2SdbvSXjZeJuru+ipyGeICk/p8=";
   };
 
-  cargoSha256 = "0fjs76n6bbbv83s213h2dgsszgxy4hbjsclyk9m81b3bfbmmb9sa";
+  cargoSha256 = "sha256-RAkSCpWG/lr8zymlvQQwq/KWkY+uQXGqWdUn7ySJ8dA=";
 
   passthru = {
     updateScript = nix-update-script {
