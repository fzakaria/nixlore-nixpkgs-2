From: "Julien Salleyron" <julien.salleyron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3d: 5.5.1 -> 5.5.2
Date: Thu, 17 Aug 2023 13:41:48 +0000
Message-ID: <249741.patch.49ec25ea912f@nixpkgs.nixlore.dev>
In-Reply-To: <249741@nixpkgs.nixlore.dev>
References: <249741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249741/commits/49ec25ea912fe0171ab309e2b369ca1915907b7b
X-GitHub-Login: juliens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3d/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3d/default.nix b/pkgs/applications/networking/cluster/k3d/default.nix
index 7c60f7f783ee..b02dcd3d8393 100644
--- a/pkgs/applications/networking/cluster/k3d/default.nix
+++ b/pkgs/applications/networking/cluster/k3d/default.nix
@@ -15,13 +15,13 @@ let
 in
 buildGoModule rec {
   pname = "k3d";
-  version = "5.5.1";
+  version = "5.5.2";
 
   src = fetchFromGitHub {
     owner = "k3d-io";
     repo = "k3d";
     rev = "refs/tags/v${version}";
-    hash = "sha256-cXUuWR5ALgCgr1bK/Qpdpo978p3PRL3/H6j1T7DKrT4=";
+    hash = "sha256-Pa2kqeVl+TEsHOpnE7+iG3feYVAuYrDYnWyDpWJay7M=";
   };
 
   vendorHash = null;
