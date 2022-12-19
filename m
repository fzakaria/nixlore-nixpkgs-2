From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hans: 1.0 -> 1.1
Date: Mon, 19 Dec 2022 05:49:04 +0000
Message-ID: <206802.patch.aa7ab24301ab@nixpkgs.nixlore.dev>
In-Reply-To: <206802@nixpkgs.nixlore.dev>
References: <206802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206802/commits/aa7ab24301ab0ebd44c25efcc6c8fa10c22c773e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/hans/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/hans/default.nix b/pkgs/tools/networking/hans/default.nix
index 04271d6ef710..86855cf6034f 100644
--- a/pkgs/tools/networking/hans/default.nix
+++ b/pkgs/tools/networking/hans/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   pname = "hans";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
-    sha256 = "1qnfl7wr5x937b6jx3vhhvnwnrclrqvq7d7zxbfhk74pdwnjy8n4";
+    sha256 = "sha256-r6IDs8Seys94LBNnedcfVX5aW8x//ZN0Yh/DGTg8niA=";
     rev = "v${version}";
     repo = "hans";
     owner = "friedrich";
