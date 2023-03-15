From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tubekit-unwrapped: 4 -> 5
Date: Wed, 15 Mar 2023 11:22:06 +0000
Message-ID: <221304.patch.2b85e710a2ac@nixpkgs.nixlore.dev>
In-Reply-To: <221304@nixpkgs.nixlore.dev>
References: <221304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221304/commits/2b85e710a2ac6c8e2fd9e079266f1f1dc8efc4cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tubekit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tubekit/default.nix b/pkgs/applications/networking/cluster/tubekit/default.nix
index f4a051c9adb7..afcef293c1d8 100644
--- a/pkgs/applications/networking/cluster/tubekit/default.nix
+++ b/pkgs/applications/networking/cluster/tubekit/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "tubekit";
-  version = "4";
+  version = "5";
 
   src = fetchFromGitHub {
     owner = "reconquest";
     repo = "tubekit";
     rev = "refs/tags/v${version}";
-    hash = "sha256-sq91uR8ITMOv8hivwKQR02mMlJpjDHw6RxiwVUrpwnY=";
+    hash = "sha256-fUe5bMFF569A9Xdx3bfQH2DzbQDRfZ+ewlDL+gK2gWw=";
   };
 
-  vendorHash = "sha256-qrGzmr1dZPn5r2WBJA7FT7RTqP2sxnrXgbrnKlnpF0Y=";
+  vendorHash = "sha256-qAmkUV5l5g8/w8ZTYFGYvd9I8NUk8rMYjutenHvTRnw=";
 
   meta = with lib; {
     description = "Kubectl alternative with quick context switching";
