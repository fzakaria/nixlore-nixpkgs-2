From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhoas: 0.51.7 -> 0.51.9
Date: Wed, 28 Dec 2022 13:35:18 +0000
Message-ID: <208106.patch.f55c9ff28870@nixpkgs.nixlore.dev>
In-Reply-To: <208106@nixpkgs.nixlore.dev>
References: <208106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208106/commits/f55c9ff28870d6eacf79fededc96a87f46740078
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/rhoas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/rhoas/default.nix b/pkgs/tools/admin/rhoas/default.nix
index d88cedf81ad4..361cf8252d7a 100644
--- a/pkgs/tools/admin/rhoas/default.nix
+++ b/pkgs/tools/admin/rhoas/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "rhoas";
-  version = "0.51.7";
+  version = "0.51.9";
 
   src = fetchFromGitHub {
     owner = "redhat-developer";
     repo = "app-services-cli";
     rev = "v${version}";
-    sha256 = "sha256-sgAr9v3nkMZ8linvR5AhYZV0NQuVqMnueGOo/KLqPc0=";
+    sha256 = "sha256-KDEKuaLFVptQs+h0NBlPt0z9kBb3FkroG5mfEgFFCxM=";
   };
 
   vendorSha256 = null;
