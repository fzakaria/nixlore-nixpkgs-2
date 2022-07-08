From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boulder: 2022-06-21 -> 2022-07-05
Date: Fri, 08 Jul 2022 04:18:24 +0000
Message-ID: <180621.patch.01d94f5bbe26@nixpkgs.nixlore.dev>
In-Reply-To: <180621@nixpkgs.nixlore.dev>
References: <180621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180621/commits/01d94f5bbe2649d4ca8c7e8246c549f70dc474b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/boulder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
index e953248b26fa..d491ba09a25e 100644
--- a/pkgs/tools/admin/boulder/default.nix
+++ b/pkgs/tools/admin/boulder/default.nix
@@ -6,14 +6,14 @@
 
 buildGoModule rec {
   pname = "boulder";
-  version = "2022-06-21";
+  version = "2022-07-05";
   rev = "09f87bb31a57f9a04932b7175fab1e3cabffd86f";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
     repo = "boulder";
     rev = "release-${version}";
-    sha256 = "sha256-Q5fMM3UXMFqmpJks1xnINeKBA7dDam4bfczO3D43Yoo=";
+    sha256 = "sha256-wwpn9pk4uY1WLyMcTblcd4hIMHAvvOX9X4U+tp3se4Y=";
   };
 
   vendorSha256 = null;
