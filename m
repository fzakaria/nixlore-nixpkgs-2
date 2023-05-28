From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Conv tabs to spaces in nix-file
Date: Sun, 28 May 2023 18:18:10 +0000
Message-ID: <234661.patch.e749c80a062f@nixpkgs.nixlore.dev>
In-Reply-To: <234661@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661/commits/e749c80a062f773fd394837e3d391be1753573cf
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ttfsample/default.nix | 32 +++++++++++++--------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/ttfsample/default.nix b/pkgs/tools/misc/ttfsample/default.nix
index d84b93e20c27..8d52b222dd9a 100644
--- a/pkgs/tools/misc/ttfsample/default.nix
+++ b/pkgs/tools/misc/ttfsample/default.nix
@@ -1,22 +1,22 @@
 { buildGoModule , fetchFromGitHub , lib
 }:
 buildGoModule rec {
-	pname = "ttfsample";
-	version = "0.3.0";
+        pname = "ttfsample";
+        version = "0.3.0";
 
-	src = fetchFromGitHub {
-		owner = "StefanSchroeder";
-		repo = "ttfsample";
-		rev = "${version}";
-		hash = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
+        src = fetchFromGitHub {
+                owner = "StefanSchroeder";
+                repo = "ttfsample";
+                rev = "${version}";
+                hash = "sha256-qB6n0xaBvjmBOOId4SLjc5Oi59DbtvLdSUw98AZcn0o=";
 
-	};
-	vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";
-	meta = with lib; {
-		description = "Create images of fonts";
-		homepage = "https://github.com/StefanSchroeder/ttfsample";
-		license = licenses.mit;
-		maintainers = with maintainers; [ stefanschroeder ];
-		mainProgram = "ttfsample";
-	};
+        };
+        vendorSha256 = "sha256-7kse3MYIj3Q0WL/fgR6TFmMGNQUSKuJM7+IqB83rwFY=";
+        meta = with lib; {
+                description = "Create images of fonts";
+                homepage = "https://github.com/StefanSchroeder/ttfsample";
+                license = licenses.mit;
+                maintainers = with maintainers; [ stefanschroeder ];
+                mainProgram = "ttfsample";
+        };
 }
