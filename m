From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleepyhead: 1.0.0-beta-git -> 20160426
Date: Thu, 28 Oct 2021 22:44:44 +0000
Message-ID: <143489.patch.a4565cfff886@nixpkgs.nixlore.dev>
In-Reply-To: <143489@nixpkgs.nixlore.dev>
References: <143489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143489/commits/a4565cfff886f73f2829dbf1ace62507cfe163d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sleepyhead/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
index bf8a9efb9fd0..77118ce768fd 100644
--- a/pkgs/applications/misc/sleepyhead/default.nix
+++ b/pkgs/applications/misc/sleepyhead/default.nix
@@ -2,14 +2,14 @@
 
 let
   name = "sleepyhead-${version}";
-  version = "1.0.0-beta-git";
+  version = "20160426";
 in mkDerivation {
   inherit name;
 
   src = fetchgit {
     url = "https://gitlab.com/sleepyhead/sleepyhead-code.git";
     rev = "9e2329d8bca45693231b5e3dae80063717c24578";
-    sha256 = "0448z8gyaxpgpnksg34lzmffj36jdpm0ir4xxa5gvzagkx0wk07h";
+    sha256 = "sha256-8IDJQZ9P/f2K6p3kCOpt0gzpXP2UjKenve925R/6iBA=";
   };
 
   buildInputs = [
