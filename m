From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cudatoolkit_11_1: add missing top-level attribute
Date: Wed, 10 Feb 2021 12:35:23 +0000
Message-ID: <112648.patch.23fecf0d5a13@nixpkgs.nixlore.dev>
In-Reply-To: <112648@nixpkgs.nixlore.dev>
References: <112648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112648/commits/23fecf0d5a1317ad9b1902674d4b2e79e92be080
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 050a4fcb7278..9ae0f6906f6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3402,6 +3402,7 @@ in
     cudatoolkit_10_2
     cudatoolkit_11
     cudatoolkit_11_0
+    cudatoolkit_11_1
     cudatoolkit_11_2;
 
   cudatoolkit = cudatoolkit_10;
