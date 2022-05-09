From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pprof: unstable-2021-09-30 -> unstable-2022-05-09
Date: Mon, 09 May 2022 21:38:40 +0000
Message-ID: <172251.patch.33ca5b98b4ab@nixpkgs.nixlore.dev>
In-Reply-To: <172251@nixpkgs.nixlore.dev>
References: <172251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172251/commits/33ca5b98b4ab4966b1a2923f0fc0a03e2980d6a8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed build failure against binutils-2.28.
---
 pkgs/development/tools/profiling/pprof/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
index 03460f7f04c0..7ff94299afcf 100644
--- a/pkgs/development/tools/profiling/pprof/default.nix
+++ b/pkgs/development/tools/profiling/pprof/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "pprof";
-  version = "unstable-2021-09-30";
+  version = "unstable-2022-05-09";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "pprof";
-    rev = "7fe48b4c820be13151ae35ce5a5e3f54f1b53eef";
-    sha256 = "05nr3igdigs1586qplwfm17hfw0v81jy745g6vayq7cbplljfjb1";
+    rev = "59ca7ad80af3faf4f87f4d82ff02f5d390c08ed6";
+    sha256 = "0jni73ila3glg7rl11v0al947d94dd0syhkjqnliaryh8dkxbx80";
   };
 
-  vendorSha256 = "0yl8y3m2ia3cwxhmg1km8358a0225khimv6hcvras8r2glm69h3f";
+  vendorSha256 = "0vr8jp3kxgadb73g67plfrl5dkxfwrxaxjs664918jssy25vyk2y";
 
   meta = with lib; {
     description = "A tool for visualization and analysis of profiling data";
