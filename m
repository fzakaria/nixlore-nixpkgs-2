From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] update again
Date: Fri, 13 Aug 2021 03:04:19 +0000
Message-ID: <133698.patch.40e372cbb4c9@nixpkgs.nixlore.dev>
In-Reply-To: <133698@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698/commits/40e372cbb4c979ac5ea9c41bbb716372c9560b17
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 1ec0bcf879fd..8f299bea8a10 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -20,7 +20,7 @@
 }:
 let
   pname = "github-actions-runner";
-  version = "2.280.3";
+  version = "2.281.1";
 
   deps = (import ./deps.nix { inherit fetchurl; });
   nugetPackages = map
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
     repo = "runner";
     # v${version} would be better but causes nuget to barf,
     # so hash version of the tag instead.
-    rev = "409920e9f03bd38fe6e58807f069394993ce32e4";
-    sha256 = "sha256:0h13jlr6pah6sdndv4l53fc5hxk0n4ds87jvv61mvpjmdh9rx8xv";
+    rev = "c8caf59bb7adaa87c4cf8f61372670d338a13f2d";
+    sha256 = "sha256:1v81mrqxdcfwxzvd9d71brn9kjhi1zgalqa582fmly9h7i54ap9n";
   };
 
   nativeBuildInputs = [
