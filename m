From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-11-30 -> 0-unstable-2026-12-06
Date: Sat, 12 Dec 2026 23:35:17 +0000
Message-ID: <601593.patch.2fa7e157af25@nixpkgs.nixlore.dev>
In-Reply-To: <601593@nixpkgs.nixlore.dev>
References: <601593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601593/commits/2fa7e157af25dbdd83c99d4dc82573bb285e916a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 7164ba15a1c0..3d0e78ea878c 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-06";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "8db8b2e5ff2064f48bb7079bd9904ff8bc98cfb7";
-    hash = "sha256-AXKmKpf+0VstVpIMRMEYGKMqJ4aB7Qs+wxq1ToZjZEc=";
+    rev = "47c5fe5dc793e91ad6dc0f319a50705bae994b6b";
+    hash = "sha256-fEp1ukJljVQwpzUcsr/soZfFgW4ANbCOeaXfoe4hpIs=";
   };
 
   dontConfigure = true;
