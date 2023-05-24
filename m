From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harec: unstable-2023-02-18 -> unstable-2023-04-25
Date: Wed, 24 May 2023 04:26:35 +0000
Message-ID: <233732.patch.5595e88de982@nixpkgs.nixlore.dev>
In-Reply-To: <233732@nixpkgs.nixlore.dev>
References: <233732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233732/commits/5595e88de982474ba6cc9c4d7f4a7a246edb4980
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hare/harec/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/hare/harec/default.nix b/pkgs/development/compilers/hare/harec/default.nix
index ef5fae31b364..15aff4a7d847 100644
--- a/pkgs/development/compilers/hare/harec/default.nix
+++ b/pkgs/development/compilers/hare/harec/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "harec";
-  version = "unstable-2023-02-18";
+  version = "unstable-2023-04-25";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "harec";
-    rev = "dd50ca7740408e3c6e41c0ca48b59b9f7f5911f2";
-    hash = "sha256-616mPMdy4yHHuwGcq+aDdEOteEiWgufRzreXHGhmHr0=";
+    rev = "068e8da091f9053726251bc221abf40fdea630ff";
+    hash = "sha256-PPR0d+6JJRzPURW7AznloBSrtylMJExNCGCxFMl2LsA=";
   };
 
   nativeBuildInputs = [
