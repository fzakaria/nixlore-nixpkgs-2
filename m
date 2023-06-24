From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minio-client: 2023-05-30T22-41-38Z -> 2023-06-19T19-31-19Z
Date: Sat, 24 Jun 2023 21:37:34 +0000
Message-ID: <239643.patch.38d96db05556@nixpkgs.nixlore.dev>
In-Reply-To: <239643@nixpkgs.nixlore.dev>
References: <239643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239643/commits/38d96db05556a5a460f25b6ff683b2dac52f5977
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/minio-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/minio-client/default.nix b/pkgs/tools/networking/minio-client/default.nix
index f8c4175e8a3c..8bf3495b9729 100644
--- a/pkgs/tools/networking/minio-client/default.nix
+++ b/pkgs/tools/networking/minio-client/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "minio-client";
-  version = "2023-05-30T22-41-38Z";
+  version = "2023-06-19T19-31-19Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "mc";
     rev = "RELEASE.${version}";
-    sha256 = "sha256-PTkT4i7NNLeSGUyrG/bIkPTnIBIA1hTSBUUpJWkdNS0=";
+    sha256 = "sha256-MYif7FBk7XI1qRD/vb6LV/pq3B9hTq7XjX7yJcJWJVk=";
   };
 
-  vendorHash = "sha256-kjFAUBgMsydP4K32Yiu6BSA8heFhWEBf21iZs+1llCA=";
+  vendorHash = "sha256-Q2WT9XTcgm9kY04LExYiIPYZOyLEITF4WH7jJx4Wbes=";
 
   subPackages = [ "." ];
 
