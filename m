From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Wed, 19 Aug 2020 20:03:25 +0000
Message-ID: <95818.patch.0676f719510b@nixpkgs.nixlore.dev>
In-Reply-To: <95818@nixpkgs.nixlore.dev>
References: <95818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95818/commits/0676f719510b9112a2dfc6e99fe947787f0ce7ec
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/semantik/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/semantik/default.nix b/pkgs/applications/office/semantik/default.nix
index 539116d38ec4..371dd52a8402 100644
--- a/pkgs/applications/office/semantik/default.nix
+++ b/pkgs/applications/office/semantik/default.nix
@@ -29,7 +29,7 @@ mkDerivation rec {
   src = fetchFromGitLab {
     owner = "ita1024";
     repo = "semantik";
-    rev = "semantik-${version}"; 
+    rev = "semantik-${version}";
     sha256 = "0dkg6mbnsbvbis17iz8v59wlhld93nc51abnkbyqvvkyyiqb006c";
   };
 
@@ -58,7 +58,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [ (lib.getDev qtsvg) (lib.getLib qtsvg) python3 pkg-config wafHook cmake ];
 
-  buildInputs = [ 
+  buildInputs = [
     qtbase
     qtwebengine
     qtsvg
