From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.106.1 -> 2.107.0
Date: Sat, 12 Dec 2026 23:52:27 +0000
Message-ID: <601602.patch.c5b3c1bcc883@nixpkgs.nixlore.dev>
In-Reply-To: <601602@nixpkgs.nixlore.dev>
References: <601602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601602/commits/c5b3c1bcc883ddfd053ffd3acce0f5328a80988f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.106.1...v2.107.0

Changelog: https://github.com/cli/cli/releases/tag/v2.107.0
(cherry picked from commit 87eb05979561731e50640087eca7da3e43e2066d)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 22676972c096..b0f18d118916 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.106.1";
+  version = "2.107.0";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gsIFFWOTXwQXoLSCvCgtaXWJ4QeMv4DvlSdrfLsiBk4=";
+    hash = "sha256-EcO1p3dw49IDQnFzhJdsPd/AWJWcYiwLc1tHefwLgeE=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-Be3ziofiKo2ZrsM0bpb310DrbQhELDTY+R4qdpbHBUo=";
+  vendorHash = "sha256-D3ENR85VD6Q+3zBOA1M4TCuierFeXBgLmnuuVhRthH4=";
 
   nativeBuildInputs = [
     installShellFiles
