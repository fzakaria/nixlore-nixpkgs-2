From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-valgrind: 1.3.0 -> 2.0.0
Date: Fri, 19 Mar 2021 12:20:09 +0000
Message-ID: <116839.patch.fb1a11c878b0@nixpkgs.nixlore.dev>
In-Reply-To: <116839@nixpkgs.nixlore.dev>
References: <116839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116839/commits/fb1a11c878b07875e24b366a67e66f58c3cd54af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-valgrind/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-valgrind/default.nix b/pkgs/development/tools/rust/cargo-valgrind/default.nix
index 1c1a4c32c623..c5f5331bf400 100644
--- a/pkgs/development/tools/rust/cargo-valgrind/default.nix
+++ b/pkgs/development/tools/rust/cargo-valgrind/default.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-valgrind";
-  version = "1.3.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "jfrimmel";
     repo = "cargo-valgrind";
-    # repo lacks the 1.3.0 tag
+    # repo lacks the 2.0.0 tag
     # https://github.com/jfrimmel/cargo-valgrind/issues/33
     rev = "d47dd810e3971d676cde5757df8b2e05ed563e41";
     sha256 = "163ch5bpwny1di758rpfib1ddqclxm48j0lmmv741ji3l4nqid32";
   };
 
-  cargoSha256 = "008s1y3pkn8613kp1gqf494fs93ix0nrwhrkqi5q9bim2mixgccb";
+  cargoSha256 = "sha256-nFc5xqYZ4Jb/0NIuhUbkvs+p+l5OScKwJVewwZF+ff0=";
 
   passthru = {
     updateScript = nix-update-script {
