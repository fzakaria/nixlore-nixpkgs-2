From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox_decrypt: unstable-2023-07-06 -> unstable-2023-07-26
Date: Thu, 27 Jul 2023 15:32:10 +0000
Message-ID: <245755.patch.d65415454a96@nixpkgs.nixlore.dev>
In-Reply-To: <245755@nixpkgs.nixlore.dev>
References: <245755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245755/commits/d65415454a961a6bd2d54b6558648803946ccddf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/firefox_decrypt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
index def4fc50c103..ebc1b5b612ed 100644
--- a/pkgs/tools/security/firefox_decrypt/default.nix
+++ b/pkgs/tools/security/firefox_decrypt/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonApplication rec {
   pname = "firefox_decrypt";
-  version = "unstable-2023-07-06";
+  version = "unstable-2023-07-26";
 
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "unode";
     repo = pname;
-    rev = "2c61b27e6754cdf6a518ea617d05433f5ccf9f39";
-    sha256 = "sha256-/Q6ET6NJ23eYo0ywYMY5TPYpzPHGDzH5+wEpFdsibh8=";
+    rev = "a3b981efa86ce53503ddbbbd9181ea430965d148";
+    sha256 = "sha256-DRkhx6NIZ/RRxxw3/R+kZ13+IAqytBt9endEW9RvCq4=";
   };
 
   nativeBuildInputs = [
