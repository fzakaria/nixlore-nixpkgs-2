From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envoy: 1.25.1 -> 1.25.3
Date: Sat, 25 Mar 2023 13:33:46 +0000
Message-ID: <223069.patch.b2258ed67c3c@nixpkgs.nixlore.dev>
In-Reply-To: <223069@nixpkgs.nixlore.dev>
References: <223069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223069/commits/b2258ed67c3c106c70dc01bc64d4734770496e48
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/envoy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
index 2bed890ceef2..27e71593e1a0 100644
--- a/pkgs/servers/http/envoy/default.nix
+++ b/pkgs/servers/http/envoy/default.nix
@@ -21,13 +21,13 @@
 
 buildBazelPackage rec {
   pname = "envoy";
-  version = "1.25.1";
+  version = "1.25.3";
   bazel = bazel_5;
   src = fetchFromGitHub {
     owner = "envoyproxy";
     repo = "envoy";
     rev = "v${version}";
-    sha256 = "sha256-qA3+bta2vXGtAYX3mg+CmSIEitk4576JQB/QLPsj9Vc=";
+    sha256 = "sha256-kL9SWp9HuYb4nqRNhBZxRWqQQeADP8fU+0t21UgdLrs=";
 
     # We need the commit hash, since Bazel stamps the build with it
     leaveDotGit = true;
@@ -74,8 +74,8 @@ buildBazelPackage rec {
 
   fetchAttrs = {
     sha256 = {
-      x86_64-linux = "sha256-H2s8sTbmKF+yRfSzLsZAT2ckFuunFwh/FMSKj+GYyPM=";
-      aarch64-linux = "sha256-R9jzy/dpdCcGgT9yq59Wo/IN/bVo6fxnVPGhLMZ9fbM=";
+      x86_64-linux = "sha256-aqyKYVAjtmiJsyGxoXj0Q0rAPy1UeRAw5TyN97kJPw4=";
+      aarch64-linux = "sha256-qgaBm2VWMiv2wBkpiFhVBOhdcfFu0mKwex0+mGStGJ8=";
     }.${stdenv.system} or (throw "unsupported system ${stdenv.system}");
     dontUseCmakeConfigure = true;
     dontUseGnConfigure = true;
