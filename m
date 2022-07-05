From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conform: 0.1.0-alpha.25 -> 0.1.0-alpha.26
Date: Tue, 05 Jul 2022 16:39:00 +0000
Message-ID: <180256.patch.434f17b3e708@nixpkgs.nixlore.dev>
In-Reply-To: <180256@nixpkgs.nixlore.dev>
References: <180256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180256/commits/434f17b3e708f5f6628f0ed84ab0d54d49627931
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/conform/default.nix   | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/conform/default.nix b/pkgs/applications/version-management/git-and-tools/conform/default.nix
index 23ed7dc1b486..67741d55ceb2 100644
--- a/pkgs/applications/version-management/git-and-tools/conform/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/conform/default.nix
@@ -2,21 +2,20 @@
 
 buildGoModule rec {
   pname = "conform";
-  version = "0.1.0-alpha.25";
+  version = "0.1.0-alpha.26";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "conform";
     rev = "v${version}";
-    sha256 = "sha256-WgWgigpqPoEBY4tLjbzK02WFwrCWPGQWJ5eakLv5IWw=";
+    sha256 = "sha256-+VOwQE2uhoQ4sSXa/SVbyjLn9An08D4GQHxxDRRuXks=";
   };
-
   vendorSha256 = "sha256-Oigt7tAK4jhBQtfG1wdLHqi11NWu6uJn5fmuqTmR76E=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/talos-systems/conform/internal/version.Tag=v${version}"
+    "-X github.com/siderolabs/conform/internal/version.Tag=v${version}"
   ];
 
   checkInputs = [ git ];
