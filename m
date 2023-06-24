From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minio-client: 2023-06-19T19-31-19Z -> 2023-06-23T18-12-07Z
Date: Sat, 24 Jun 2023 21:37:35 +0000
Message-ID: <239643.patch.4c03a248c73d@nixpkgs.nixlore.dev>
In-Reply-To: <239643@nixpkgs.nixlore.dev>
References: <239643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239643/commits/4c03a248c73d124110682ed9589db22745b857cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/minio/mc/compare/RELEASE.2023-06-19T19-31-19Z...RELEASE.2023-06-23T18-12-07Z
---
 pkgs/tools/networking/minio-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/minio-client/default.nix b/pkgs/tools/networking/minio-client/default.nix
index 8bf3495b9729..37645f5f055a 100644
--- a/pkgs/tools/networking/minio-client/default.nix
+++ b/pkgs/tools/networking/minio-client/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "minio-client";
-  version = "2023-06-19T19-31-19Z";
+  version = "2023-06-23T18-12-07Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "mc";
     rev = "RELEASE.${version}";
-    sha256 = "sha256-MYif7FBk7XI1qRD/vb6LV/pq3B9hTq7XjX7yJcJWJVk=";
+    sha256 = "sha256-nftbBSVY0rXTT9z/mVmCOZfRLI1x2pWT3A4isABdf3A=";
   };
 
-  vendorHash = "sha256-Q2WT9XTcgm9kY04LExYiIPYZOyLEITF4WH7jJx4Wbes=";
+  vendorHash = "sha256-rkIvfOIyr4ENuh+aM0FSyy4iTlngQRpErRT/FMUn+oQ=";
 
   subPackages = [ "." ];
 
