From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update pkgs/tools/misc/ttfsample/default.nix
Date: Sun, 28 May 2023 18:18:12 +0000
Message-ID: <234661.patch.e9baff99a333@nixpkgs.nixlore.dev>
In-Reply-To: <234661@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661/commits/e9baff99a333b60f4fa6908aa92eb4f18f66401a
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Groleau <alex@proof.construction>
---
 pkgs/tools/misc/ttfsample/default.nix | 33 ++++++++++++++-------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/ttfsample/default.nix b/pkgs/tools/misc/ttfsample/default.nix
index 4f5e2145903c..f66f49db117f 100644
--- a/pkgs/tools/misc/ttfsample/default.nix
+++ b/pkgs/tools/misc/ttfsample/default.nix
@@ -3,22 +3,23 @@
 , fetchFromGitHub
 }:
 buildGoModule rec {
-        pname = "ttfsample";
-        version = "0.3.0";
+  pname = "ttfsample";
+  version = "0.3.0";
 
-        src = fetchFromGitHub {
-                owner = "StefanSchroeder";
-                repo = "ttfsample";
-                rev = "${version}";
-                hash = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
+  src = fetchFromGitHub {
+    owner = "StefanSchroeder";
+    repo = "ttfsample";
+    rev = "${version}";
+    hash = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
+  };
 
-        };
-        vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";
-        meta = with lib; {
-                description = "Create images of fonts";
-                homepage = "https://github.com/StefanSchroeder/ttfsample";
-                license = licenses.mit;
-                maintainers = with maintainers; [ stefanschroeder ];
-                mainProgram = "ttfsample";
-        };
+  vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";
+
+  meta = with lib; {
+    description = "Create images of fonts";
+    homepage = "https://github.com/StefanSchroeder/ttfsample";
+    license = licenses.mit;
+    maintainers = with maintainers; [ stefanschroeder ];
+    mainProgram = "ttfsample";
+  };
 }
