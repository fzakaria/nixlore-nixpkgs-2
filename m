From: "^x3ro" <git@x3ro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oh-my-posh: 7.3.0 -> 7.16.2
Date: Wed, 19 Jan 2022 13:43:12 +0000
Message-ID: <155639.patch.a482e01f9094@nixpkgs.nixlore.dev>
In-Reply-To: <155639@nixpkgs.nixlore.dev>
References: <155639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155639/commits/a482e01f90943be4891b2beb9cbe7480a7ccc9ab
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oh-my-posh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
index ff879e49b09a..73a2af3abe19 100644
--- a/pkgs/tools/misc/oh-my-posh/default.nix
+++ b/pkgs/tools/misc/oh-my-posh/default.nix
@@ -8,17 +8,17 @@
 
 buildGoModule rec {
   pname = "oh-my-posh";
-  version = "7.3.0";
+  version = "7.16.2";
 
   src = fetchFromGitHub {
     owner = "JanDeDobbeleer";
     repo = "oh-my-posh";
     rev = "v${version}";
-    sha256 = "b8+G7LOHHz65rfhBL+IxwJhvA2JJc49gfEJboK0cFpc=";
+    sha256 = "vRStKh2IjoQaUea1jUbpnPfD1Xc9yME4eG4cPHccjAo=";
   };
   modRoot = "./src";
 
-  vendorSha256 = "u5rpXEEKCq+FLyM9/LnjfGH5cYDdhYkkGeesNmk5c1U=";
+  vendorSha256 = "LCxez5XJgANiCDmm/E57/F6X7gdMM9HXLNOFEAGpJSc=";
 
   ldflags = [
     "-s" "-w"
