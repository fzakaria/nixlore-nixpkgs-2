From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] organicmaps: 2021.09.14-4-android -> 2021.12.01-4-android
Date: Sun, 16 May 2021 16:42:49 +0000
Message-ID: <123259.patch.ae2a2229e632@nixpkgs.nixlore.dev>
In-Reply-To: <123259@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259/commits/ae2a2229e6325c0cb6e981eff5a1857488290342
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/organicmaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index ddd51371b863..6507e23c27f7 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -18,13 +18,13 @@
 
 mkDerivation rec {
   pname = "organicmaps";
-  version = "2021.09.14-4-android";
+  version = "2021.12.01-4-android";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     rev = version;
-    sha256 = "sha256-sKZKsxbP9BF4J9Ab/jDJUL5FxExbx0v7kBuxoDvfZ0M=";
+    sha256 = "sha256-1PS9vQ8KPi68MYv3TyeKE430KZb+sxuffeeltKePTQg=";
     fetchSubmodules = true;
   };
 
