From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/61] gloo: fix
Date: Mon, 30 Jan 2023 10:02:11 +0000
Message-ID: <213532.patch.22a74fb1ca29@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/22a74fb1ca299dc6e58236238b0076de4a31473a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/gloo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/gloo/default.nix b/pkgs/development/libraries/science/math/gloo/default.nix
index 180dd200c512..3890dfaad253 100644
--- a/pkgs/development/libraries/science/math/gloo/default.nix
+++ b/pkgs/development/libraries/science/math/gloo/default.nix
@@ -11,9 +11,9 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "gloo";
-    # repo has no tags. use latest commit with passing tests
-    rev = "a01540ec3dabd085ad2579aa2b7a004406e2793b";
-    sha256 = "sha256-ks4tac6JuV2cEhihayE2zm0Pq6slrzW+7CHDSg3BDOc=";
+    # repo has no tags. use latest commit
+    rev = "10909297fedab0a680799211a299203e53515032";
+    sha256 = "sha256-jDn6AkvkkmlrdFKHxG+ObHnGZNp8x2+CatZJlMmvOuI=";
   };
 
   nativeBuildInputs = [
