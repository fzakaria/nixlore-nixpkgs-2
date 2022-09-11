From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dendrite: 0.9.6 -> 0.9.7
Date: Sun, 11 Sep 2022 16:11:30 +0000
Message-ID: <190804.patch.f7e287cfd538@nixpkgs.nixlore.dev>
In-Reply-To: <190804@nixpkgs.nixlore.dev>
References: <190804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190804/commits/f7e287cfd5382f6746b7da35e8602952c014ea32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dendrite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
index cd7b56e12706..299e4e60ab61 100644
--- a/pkgs/servers/dendrite/default.nix
+++ b/pkgs/servers/dendrite/default.nix
@@ -3,16 +3,16 @@
 
 buildGoModule rec {
   pname = "matrix-dendrite";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "dendrite";
     rev = "v${version}";
-    sha256 = "sha256-IkskR/30vu/RYuCvIH3trPte0MkYhgWzHLBmb325bhM=";
+    sha256 = "sha256-Q9HqXy9f2pISFG7peMEzcndIKzNT1Nh1zU1XEUnJ00c=";
   };
 
-  vendorSha256 = "sha256-U3buvPu2mZh79DwKYrSj1Y0x3gNjuKscOyAWNKeloXQ=";
+  vendorSha256 = "sha256-Wi2Sy9cSKAawjZUFRE8ydRjQx5mcSGcIGSsTWgbVr7s=";
 
   # some tests are racy, re-enable once upstream has fixed them
   doCheck = false;
