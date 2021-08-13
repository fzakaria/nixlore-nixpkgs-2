From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] update again
Date: Fri, 13 Aug 2021 03:04:18 +0000
Message-ID: <133698.patch.060d08cc7491@nixpkgs.nixlore.dev>
In-Reply-To: <133698@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698/commits/060d08cc74919d808cd3608e8391ab12c17cfeb2
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 506a77beeb84..1ec0bcf879fd 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -20,7 +20,7 @@
 }:
 let
   pname = "github-actions-runner";
-  version = "2.280.2";
+  version = "2.280.3";
 
   deps = (import ./deps.nix { inherit fetchurl; });
   nugetPackages = map
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
     repo = "runner";
     # v${version} would be better but causes nuget to barf,
     # so hash version of the tag instead.
-    rev = "ccafb91bfbcee5bed530aa82a1a0381b2c8f260c";
-    sha256 = "sha256:01g7ljczngmxndv6qgriafvjig919zvzp7h3lhlcmlyk600jyb12";
+    rev = "409920e9f03bd38fe6e58807f069394993ce32e4";
+    sha256 = "sha256:0h13jlr6pah6sdndv4l53fc5hxk0n4ds87jvv61mvpjmdh9rx8xv";
   };
 
   nativeBuildInputs = [
